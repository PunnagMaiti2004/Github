----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    16:26:14 04/10/2025 
-- Design Name: 
-- Module Name:    jk_ff - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity jk_ff is
    Port ( J : in  STD_LOGIC;
           K : in  STD_LOGIC;
           clk : in  STD_LOGIC;
           reset : in  STD_LOGIC;
           Q : out  STD_LOGIC);
end jk_ff;

architecture Behavioral of jk_ff is
signal q_int : STD_LOGIC := '0';
begin
    process(clk, reset)
    begin
        if reset = '1' then
            q_int <= '0';  -- reset output to 0
        elsif rising_edge(clk) then
            if J = '0' and K = '0' then
                q_int <= q_int;   -- No change
            elsif J = '0' and K = '1' then
                q_int <= '0';     -- Reset
            elsif J = '1' and K = '0' then
                q_int <= '1';     -- Set
            elsif J = '1' and K = '1' then
                q_int <= not q_int;  -- Toggle
            end if;
        end if;
    end process;

end Behavioral;

