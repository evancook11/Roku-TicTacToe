sub init()
	m.grid = m.top.findNode("gameBoard")
	m.grid.content = populateBoard()
	m.grid.setFocus(true)
	m.curPlayer = "X"
	m.grid.observeField("itemSelected", "handleTileClick")
	m.layoutGroup = m.top.findNode("LayoutGroup")

	centerLayoutGroup()

end sub

sub centerLayoutGroup()
	uiResolution = m.top.getScene().currentDesignResolution
	screenWidth = uiResolution.width
	screenHeight = uiResolution.height
	groupRect = m.layoutGroup.boundingRect()
	x = screenWidth / 2
	y = screenHeight / 2
	m.layoutGroup.translation = [x, y]
end sub

sub populateBoard() as Object
	content = createObject("roSGNode", "ContentNode")
	for i = 0 to 8
		item = content.createChild("ContentNode")
		item.addField("index", "int", true)
		item.addField("value", "string", true)
		item.addField("clicked", "boolean", true)
		item.color = "0x000000"
		item.index = i
		item.value = ""
		item.clicked = false
	end for
	return content
end sub


sub handleTileClick(event as Object)
	index = event.getData()
	content = m.grid.content.getChild(index)
	if not content.clicked
		content.clicked = true
		content.value = m.curPlayer
		if checkBoard()
			gameWon()
			return
		end if
		if m.curPlayer = "X"
			m.curPlayer = "O"
		else 
			m.curPlayer = "X"
		end if
	end if
end sub


function checkBoard() as boolean
	board = m.grid.content
	for i = 0 to 2
		if allEqual(board.getChild(i * 3).value, board.getChild(i * 3 + 1).value, board.getChild(i * 3 + 2).value)
			return true
		end if
		if allEqual(board.getChild(i).value, board.getChild(i + 3).value, board.getChild(i + 6).value)
			return true
		end if
	end for
	if allEqual(board.getChild(0).value, board.getChild(4).value, board.getChild(8).value) or allEqual(board.getChild(2).value, board.getChild(4).value, board.getChild(6).value)
		return true
	end if
	return false
end function


function allEqual(val1 as string, val2 as string, val3 as string) as boolean
	if val1 = "" or val2 = "" or val3 = ""
		return false
	end if
	return val1 = val2 and val2 = val3
end function

sub gameWon()
	winMessage = m.layoutGroup.createChild("Label")
	winMessage.text = "Player " + m.curPlayer + " Wins!"
	winMessage.horizAlign = "center"
	winMessage.vertAlign = "center"

	restartBtn = m.layoutGroup.createChild("Button")
	restartBtn.text = "Play Again"
	restartBtn.iconUri = ""
	restartBtn.focusedIconUri = ""
	restartBtn.observeField("buttonSelected", "restartGame")
	restartBtn.setFocus(true)
end sub

sub restartGame()
	m.grid.content = populateBoard()
	m.layoutGroup.removeChildIndex(m.layoutGroup.getChildCount() - 1)
	m.layoutGroup.removeChildIndex(m.layoutGroup.getChildCount() - 1)
	m.grid.setFocus(true)
end sub
