library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity contador is
  port (
    clk    : in  std_logic;
    reset  : in  std_logic;
    cuenta : out unsigned(7 downto 0)
  );
end entity;

architecture rtl of contador is
  -- Parte 1, paso 4: cada integrante modifica ESTA misma linea con su propio valor de TOPE.
  constant TOPE : unsigned(7 downto 0) := to_unsigned(200, 8);

  signal cnt : unsigned(7 downto 0);
begin

  process(clk)
  begin
    if rising_edge(clk) then
      if reset = '1' or cnt = TOPE then
        cnt <= (others => '0');
      else
        cnt <= cnt + 1;
      end if;
    end if;
  end process;

  cuenta <= cnt;

end architecture;
