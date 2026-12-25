DefinitionBlock ("", "SSDT", 2, "ARCH  ", "PWRBFIX ", 0x00000003)
{
	External (\G02F, FieldUnitObj)

	\G02F = One

	Scope (\_SB)
	{
		Device (PWRB)
		{
			Name (_HID, EisaId ("PNP0C0C"))
			Method (_INT, 0, NotSerialized)
			{
				\G02F = One
			}
			Method (_STA, 0, NotSerialized)
			{
				Return (0x0F)
			}
		}
	}
}
