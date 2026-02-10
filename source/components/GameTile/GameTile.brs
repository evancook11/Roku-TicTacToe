sub init()
	m.valueLabel = m.top.findNode("valueLabel")
	m.top.observeField("width", "updateSize")
	m.top.observeField("height", "updateSize")
	updateSize()
end sub


sub updateSize()
	m.valueLabel.width = m.top.width
	m.valueLabel.height = m.top.height
end sub

sub onContentChanged()
	content = m.top.itemContent
	m.top.color = content.color
	m.top.value = content.value
end sub

