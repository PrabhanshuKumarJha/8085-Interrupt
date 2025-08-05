library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity pc_counter is
  Port (
    pc_out : out std_logic_vector(15 downto 0);  -- Output port for the program counter
    interrupt_to_pc : in std_logic;             -- Interrupt signal
    jump : in std_logic;
    jump_to : in std_logic_vector(15 downto 0);   -- Jump signal
    clk : in std_logic                          -- Clock signal
  );
end pc_counter;

architecture Behavioral of pc_counter is
    signal pc_reg : unsigned(15 downto 0) := (others => '0');  -- Initialize pc_reg to zero
begin
    -- Process to update PC on the clock's rising edge
    process(clk)
    begin
        if rising_edge(clk) then
            if interrupt_to_pc = '0' then
                if jump = '1' then
                    pc_reg <= unsigned(jump_to);
                else
                    pc_reg <= pc_reg + 1;  -- Increment PC on each clock cycle
                end if;
            end if;
        end if;
    end process;

    -- Output assignment
    pc_out <= std_logic_vector(pc_reg);  -- Convert internal register to std_logic_vector
end Behavioral;
