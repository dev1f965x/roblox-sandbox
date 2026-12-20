-- Shop values shared by the server and the client. Clients can read this module, so it must hold no secrets.

return table.freeze({
	SPEED_BOOST_COST = 5,
	BOOSTED_WALK_SPEED = 32,
	BOOST_SECONDS = 10,
})
