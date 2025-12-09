library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity myComputer_top is
    port(
        clk      : in std_logic;
        rst      : in std_logic
    );
end entity myComputer_top;

architecture rtl of myComputer_top is

    
    signal Result : std_logic_vector(7 downto 0);
    signal Address : std_logic_vector(7 downto 0);   
    signal PCPlus  : std_logic_vector(7 downto 0);   
    signal instr   : std_logic_vector(7 downto 0);   
    signal PCTarget: std_logic_vector(7 downto 0);   
    signal PCNew   : std_logic_vector(7 downto 0);    
 
    signal CtrlJump : std_logic;
    signal CtrlAluSrc : std_logic;
    signal CtrlAluOp  : std_logic_vector(2 downto 0);
    
    
    signal AValue, BValue : std_logic_vector(7 downto 0);  
    signal ImmExt   : std_logic_vector(7 downto 0);  
    signal BSrc      : std_logic_vector(7 downto 0);  
    signal Zero      : std_logic;                     

begin

    
    -- Instâncias
 
    
    ula_inst: entity work.ula 
        port map(
            A      => AValue,      
            B      => BSrc,        
            CtrlOp => CtrlAluOp,   
            Result => Result,   
            Zero   => Zero          
        );
    
    mux2_inst: entity work.mux2
        port map(
            BValue     => BValue,
            ImmExt     => ImmExt,
            CtrlAluSrc => CtrlAluSrc,
            BSrc       => BSrc
        );
    
     
    extend3to8_inst: entity work.extend3to8
        port map (
            instr   => instr,    
            ImmExt  => ImmExt    
        );
    
    
    regs_inst: entity work.regs
        port map (
            clk    => clk,
            rst    => rst,
            instr  => instr,
            Result => Result,   
            AValue => AValue,
            BValue => BValue
        );

    control_inst: entity work.control
        port map (
            instr       => instr,
            CtrlJump    => CtrlJump,
            CtrlAluSrc  => CtrlAluSrc,
            CtrlAluOp   => CtrlAluOp
        );

    pc_inst: entity work.pc
        port map (
            clk   => clk,
            rst   => rst,
            PCNew => PCNew,
            Address => Address
        );

    sum_inst: entity work.sum
        port map (
            Address => Address,
            PCPlus  => PCPlus
        );

    memory_inst: entity work.memory_rom
        port map (
            Address  => Address,
            instr => instr
        );

    extend_inst: entity work.extend4to8
        port map (
            instr       => instr,
            PCTarget => PCTarget
        );
        
    mux_inst: entity work.mux1
        port map (
            PCPlus   => PCPlus,
            PCTarget => PCTarget,
            CtrlJump => CtrlJump,
            PCNew    => PCNew
        );

end architecture rtl;
