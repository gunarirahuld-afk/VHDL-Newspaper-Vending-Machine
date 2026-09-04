<<<<<<< HEAD
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_newspaper_vending is
end tb_newspaper_vending;

architecture RTL of tb_newspaper_vending is

    signal clk       : STD_LOGIC := '0';
    signal reset     : STD_LOGIC := '0';
    signal nickel    : STD_LOGIC := '0';
    signal dime      : STD_LOGIC := '0';
    signal newspaper : STD_LOGIC;

begin

    DUT : entity work.newspaper_vending
        port map (
            clk       => clk,
            reset     => reset,
            nickel    => nickel,
            dime      => dime,
            newspaper => newspaper
        );

    process
begin
    for i in 0 to 20 loop
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end loop;
    wait;
end process;

    process
    begin

        reset <= '1';
        wait for 10 ns;

        reset <= '0';
        wait for 10 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 10 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 10 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 20 ns;

        dime <= '1';
        wait for 10 ns;
        dime <= '0';
        wait for 10 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 20 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 10 ns;

        dime <= '1';
        wait for 10 ns;
        dime <= '0';
        wait for 20 ns;

        dime <= '1';
        wait for 10 ns;
        dime <= '0';
        wait for 10 ns;

        assert false report "Simulation completed" severity failure;

    end process;

=======
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_newspaper_vending is
end tb_newspaper_vending;

architecture RTL of tb_newspaper_vending is

    signal clk       : STD_LOGIC := '0';
    signal reset     : STD_LOGIC := '0';
    signal nickel    : STD_LOGIC := '0';
    signal dime      : STD_LOGIC := '0';
    signal newspaper : STD_LOGIC;

begin

    DUT : entity work.newspaper_vending
        port map (
            clk       => clk,
            reset     => reset,
            nickel    => nickel,
            dime      => dime,
            newspaper => newspaper
        );

    process
begin
    for i in 0 to 20 loop
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end loop;
    wait;
end process;

    process
    begin

        reset <= '1';
        wait for 10 ns;

        reset <= '0';
        wait for 10 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 10 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 10 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 20 ns;

        dime <= '1';
        wait for 10 ns;
        dime <= '0';
        wait for 10 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 20 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 10 ns;

        dime <= '1';
        wait for 10 ns;
        dime <= '0';
        wait for 20 ns;

        dime <= '1';
        wait for 10 ns;
        dime <= '0';
        wait for 10 ns;

        assert false report "Simulation completed" severity failure;

    end process;

>>>>>>> f084f73919323b3ad107c377e4296955a1fef999
end RTL;