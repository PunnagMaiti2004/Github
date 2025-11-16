--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   16:39:11 04/10/2025
-- Design Name:   
-- Module Name:   /home/punnag-maiti/Desktop/13000123063/jk_ff/tb_jk_ff.vhd
-- Project Name:  jk_ff
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: jk_ff
-- 
-- Dependencies:
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
-- Notes: 
-- This testbench has been automatically generated using types std_logic and
-- std_logic_vector for the ports of the unit under test.  Xilinx recommends
-- that these types always be used for the top-level I/O of a design in order
-- to guarantee that the testbench will bind correctly to the post-implementation 
-- simulation model.
--------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;
 
ENTITY tb_jk_ff IS
END tb_jk_ff;
 
ARCHITECTURE behavior OF tb_jk_ff IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT jk_ff
    PORT(
         J : IN  std_logic;
         K : IN  std_logic;
         clk : IN  std_logic;
         reset : IN  std_logic;
         Q : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal J : std_logic := '0';
   signal K : std_logic := '0';
   signal clk : std_logic := '0';
   signal reset : std_logic := '0';

 	--Outputs
   signal Q : std_logic;

   -- Clock period definitions
   constant clk_period : time := 2 ps;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: jk_ff PORT MAP (
          J => J,
          K => K,
          clk => clk,
          reset => reset,
          Q => Q
        );

   -- Clock process definitions
   clk_process :process
   begin
		clk <= '0';
		wait for clk_period/2;
		clk <= '1';
		wait for clk_period/2;
   end process;
 

   -- Stimulus process
   stim_proc: process
   begin		
      
		J <= '0'; K <= '0'; Reset <= '0';
		wait for 2 ps;
		J <= '0'; K <= '1'; Reset <= '0';
		wait for 2 ps;
		J <= '1'; K <= '0'; Reset <= '0';
		wait for 2 ps;
		J <= '1'; K <= '1'; Reset <= '0';
		wait for 2 ps;
		J <= '0'; K <= '0'; Reset <= '1';
		wait for 2 ps;
		
   end process;

END;
