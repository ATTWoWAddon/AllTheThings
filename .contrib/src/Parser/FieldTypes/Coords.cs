using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using static ATT.Framework;

namespace ATT.FieldTypes
{
	public class Coords : IExportableField, IProcessedField, IEnumerable<Coord>
	{
		public const string Field = "coords";

		private readonly IDictionary<string, object> _data;
		private HashSet<Coord> _coords = new HashSet<Coord>();
		private Coord[] _coordIndexed;
		private int _indexedCount;

		public bool HasData => _coords.Count > 0;

		public int Count => _coords.Count;

		public Coord this[int index]
		{
			get
			{
				if (_coordIndexed == null || _indexedCount != _coords.Count)
				{
					_coordIndexed = _coords.ToArray();
					_indexedCount = _coordIndexed.Length;
				}
				return _coordIndexed[index];
			}
		}

		private Coords(IDictionary<string, object> data) { _data = data; }

		public override string ToString()
		{
			return !HasData ? "[]" : $"[" + string.Join(",", _coords.Select(c => c.ToString())) + "]";
		}

		public static void Merge(IDictionary<string, object> data, object value)
		{
			Coords coords;
			if (!data.TryGetValue(Field, out object coordsobj))
			{
				coords = new Coords(data);
				data[Field] = coords;
			}
			else
			{
				coords = coordsobj as Coords;
			}

			coords.Merge(value);
		}

		private void Merge(object value)
		{
			// merge a list of objects, either a single coord value or a set of coords
			if (value is Coords coords)
			{
				Merge(coords);
			}
			else if (value is List<object> newList)
			{
				Merge(newList);
			}
			else if (value is Dictionary<long, object> newCoordFormat)
			{
				Merge(newCoordFormat);
			}
			else
			{
				LogError($"Invalid Format for merging 'coords' data: {ToJSON(value)}", _data);
			}
		}

		private void Merge(Dictionary<long, object> newCoordFormat)
		{
			foreach (var keyValuePair in newCoordFormat)
			{
				if (keyValuePair.Value is List<object> coords)
				{
					foreach (var coordObj in coords)
					{
						if (coordObj is List<object> coordData)
						{
							var coord = new Coord();
							coord.UiMapID = (int)keyValuePair.Key;
							if (coordData[0].TryConvert(out double eDouble, warnOnConvert: true))
							{
								coord.X = (float)eDouble;
							}
							else
							{
								LogError($"Invalid Numeric Format for Merge - {eDouble}:{coords[0]}", _data);
							}
							if (coordData[1].TryConvert(out eDouble, warnOnConvert: true))
							{
								coord.Y = (float)eDouble;
							}
							else
							{
								LogError($"Invalid Numeric Format for Merge - {eDouble}:{coords[1]}", _data);
							}
							Merge(coord);
						}
					}
				}
			}
		}

		private void Merge(List<object> coords)
		{
			if (coords.SafeIndex(0) is List<object>)
			{
				foreach (object coordobj in coords)
				{
					// we're merging a list of lists
					if (coordobj is List<object> subcoords)
					{
						Merge(subcoords);
					}
				}
			}
			else
			{
				var coord = new Coord();
				var i = 0;

				foreach (object coordobj in coords)
				{
					// we're merging data which represents coords (coord X/Y values should parse as Double but we store as Float)
					if (coordobj.TryConvert(out double eDouble, warnOnConvert: i < 2))
					{
						switch (i)
						{
							case 0: coord.X = (float)eDouble; break;
							case 1: coord.Y = (float)eDouble; break;
							case 2: coord.UiMapID = (int)eDouble; break;
							default: LogError("Excessive entries for a single 'coord'", _data); break;
						}
					}
					else
					{
						LogError($"Invalid Numeric Format for Merge - {eDouble}:{coordobj}", _data);
					}
					i++;
				}

				if (i > 2)
					Merge(coord);
			}
		}

		private void Merge(Coords value)
		{
			foreach (var coord in value._coords)
			{
				Merge(coord);
			}
		}

		private void Merge(Coord value)
		{
			if (!_coords.Add(value.Clone()))
			{
				// due to how merging works currently, we commonly have the same object merging into itself within the DB store
				// so this logging is not currently useful
				//    // this prints for when the same object is added multiple times in the same group with identical coords, which is common for some reason...
				//    LogDebugWarn($"Duplicate 'coord' entry: {ToJSON(value)}", _data);
			}
		}

		/// <summary>
		/// Exports the points without tables for their maps: each point is one number which holds its map as well
		/// (see <see cref="Coord.TryPack"/>), sorted by map, X and Y. A single point exports the number itself, more export a list.
		/// A point which can't be packed exports as { X, Y, UiMapID }, always within a list.
		/// The addon reads all of these through app.EachCoord (lib/Table.lua), so change both together.
		/// </summary>
		public object AsExportType()
		{
			var sortedList = new List<Coord>(_coords);
			sortedList.Sort();

			var points = new List<object>(sortedList.Count);
			foreach (var coord in sortedList)
			{
				points.Add(coord.TryPack(out long packed) ? (object)packed : new List<object> { coord.X, coord.Y, coord.UiMapID });
			}
			return points.Count == 1 && points[0] is long ? points[0] : points;
		}

		/// <summary>
		/// Converts one area of ExportDB.ExplorationAreaPositionDB, { [UiMapID] = { { X, Y }, ... } }, to the format of <see cref="AsExportType"/>.
		/// The harvested source files stay by map; only the compiled database is packed.
		/// </summary>
		public static object PackExplorationArea(object area)
		{
			var coords = new Coords(new Dictionary<string, object>());
			if (area is Dictionary<long, object> byMap)
			{
				foreach (var pair in byMap) coords.MergePoints((int)pair.Key, pair.Value);
			}
			else if (area is List<object> list)
			{
				// Lua keys which start at 1 arrive as a list, which here means map 1
				for (int i = 0; i < list.Count; i++) coords.MergePoints(i + 1, list[i]);
			}
			else
			{
				LogError($"Invalid Format for exploration positions: {ToJSON(area)}");
			}
			return coords.AsExportType();
		}

		private void MergePoints(int uiMapID, object points)
		{
			if (points is List<object> list && list.All(p => p is List<object> xy && xy.Count == 2))
			{
				foreach (List<object> xy in list)
				{
					if (xy[0].TryConvert(out double x) && xy[1].TryConvert(out double y))
					{
						Merge(new Coord { X = (float)x, Y = (float)y, UiMapID = uiMapID });
						continue;
					}
					LogError($"Invalid exploration position on map {uiMapID}: {ToJSON(xy)}");
				}
				return;
			}
			LogError($"Invalid exploration positions on map {uiMapID}: {ToJSON(points)}");
		}

		public void Validate()
		{
			if (!HasData) return;

			if (_coords.Any(c => !c.Validate()))
			{
				LogError($"Invalid 'coords' data: {ToJSON(this)}", _data);
			}
		}

		public void Incorporate()
		{

		}

		public void Consolidate()
		{

		}

		IEnumerator<Coord> IEnumerable<Coord>.GetEnumerator()
		{
			return _coords.GetEnumerator();
		}

		public IEnumerator GetEnumerator()
		{
			return _coords.GetEnumerator();
		}
	}

	/// <summary>
	/// A point in a UI map view. Both packed and list exports preserve the same UiMapID.
	/// </summary>
	public class Coord : IEquatable<Coord>, IComparable<Coord>
	{
		public float X;
		public float Y;
		public int UiMapID;

		public int CompareTo(Coord other)
		{
			int mapCompare = UiMapID.CompareTo(other.UiMapID);
			if (mapCompare != 0) return mapCompare;

			int xCompare = X.CompareTo(other.X);
			if (xCompare != 0) return xCompare;

			return Y.CompareTo(other.Y);
		}

		public bool Equals(Coord other) => X == other.X && Y == other.Y && UiMapID == other.UiMapID;

		public override bool Equals(object obj) => obj is Coord other && Equals(other);

		public override int GetHashCode()
		{
			unchecked
			{
				int hash = 17;
				hash = hash * 23 + X.GetHashCode();
				hash = hash * 23 + Y.GetHashCode();
				hash = hash * 23 + UiMapID.GetHashCode();
				return hash;
			}
		}

		public Coord Clone() => new Coord
		{
			X = X,
			Y = Y,
			UiMapID = UiMapID
		};

		public float DistanceTo(Coord other)
		{
			float dx = other.X - X;
			float dy = other.Y - Y;
			return (float)Math.Sqrt(dx * dx + dy * dy);
		}

		public override string ToString() => $"[{X},{Y},{UiMapID}]";

		/// <summary>
		/// Packs the point into one number: UiMapID, then X * 100 and Y * 100 with 5 digits each.
		/// { 51.84, 48.53, 2393 } is 2393 05184 04853, so 23930518404853.
		/// Fails without losing anything for values outside of 0 to 100 or with more than 2 decimals.
		/// </summary>
		public bool TryPack(out long packed)
		{
			packed = 0;
			// decimal keeps the digits the source has (a float of 51.84 is 51.8400001...)
			decimal x = (decimal)X * 100, y = (decimal)Y * 100;
			if (x < 0 || y < 0 || x > 10000 || y > 10000 || x != decimal.Truncate(x) || y != decimal.Truncate(y)) return false;

			packed = UiMapID * 10000000000L + (long)x * 100000 + (long)y;
			return true;
		}

		public bool Validate() =>
			// apparently we have a couple valid use cases of negative coords
			//X >= 0 &&
			X <= 100 &&
			//Y >= 0 &&
			Y <= 100 &&
			UiMapID > 0;
	}
}
