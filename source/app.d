import std.stdio;
import std.string;
import std.process;
import std.conv;
import std.typecons;

void main()
{
    dchar[] cmd;

    while (true)
    {
        write("dsh> ");
        readln(cmd);

        cmd = strip(cmd);

        if (to!string(cmd) == "exit")
            break;

        string[] command = to!string(cmd).split;

        try
        {

            auto pipes = pipeProcess(command, Redirect.stdin);
            wait(pipes.pid);

            //executed = execute(command);
        }
        catch (ProcessException e)
        {
            stderr.writeln("An error occurred running this command!");
            continue;
        }
        catch (StdioException e)
        {
            stderr.writeln("An error occurred collecting to output!");
            continue;
        }
        catch (Exception e)
        {
            stderr.writeln("An error occurred!");
            continue;
        }

    }

}
