unit nxmcp.PatchPPL;

{
  Links NexusDB's nxPatchPPL only where the NexusDB version still ships it.

  NexusDB removed nxPatchPPL in 4.7537, so naming it directly in nxmcp.dpr
  stops the build there with F2613 "Unit 'nxPatchPPL' not found". The older
  versions still need it: up to 4.7528 the server engine refuses table
  restructures (add/drop/modify column, ...) unless nxPatchPPL has run, and in
  embedded mode that engine is inside nxmcp.exe.

  The version test cannot sit in the program's uses clause: $IF there does not
  see constants from units of the same clause. Here the interface makes
  nxllConst.nxVersionNumber visible to the implementation's uses clause.

  Keep this unit where nxPatchPPL was in nxmcp.dpr (right after the memory
  manager units), so the patch still initializes before other units run.
}

interface

uses
  nxllConst;

implementation

{$IF nxVersionNumber < 47537}
uses
  nxPatchPPL;
{$ENDIF}

end.
