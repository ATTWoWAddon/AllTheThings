using System;
using System.Threading;
using System.Windows.Forms;

namespace ATT
{
	/// <summary>
	/// Starts the tool. Only one copy runs at a time, so two windows can't write the same files.
	/// </summary>
	static class Program
	{
		/// <summary>
		/// The main entry point for the application.
		/// </summary>
		[STAThread]
		static void Main()
		{
			Application.EnableVisualStyles();
			Application.SetCompatibleTextRenderingDefault(false);
			using (new Mutex(true, "ATT Sync Tool", out bool createdNew))
			{
				if (createdNew) Application.Run(new MainForm());
				else MessageBox.Show("The ATT Sync Tool is already open.", "ATT Sync Tool", MessageBoxButtons.OK, MessageBoxIcon.Information);
			}
		}
	}
}
