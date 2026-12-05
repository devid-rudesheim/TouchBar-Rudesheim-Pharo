"
Adapts SpButtonPresenter as an NSButtonTouchBarItem. A tap runs the presenter's action; a new label or the enabled state of the presenter is passed on to the item.
"
Class {
	#name : 'ButtonAdapterTouchBarRudesheim',
	#superclass : 'AbstractAdapterTouchBarRudesheim',
	#category : 'Rudesheim-TouchBar-Private-Adapter',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Adapter'
}

{ #category : 'accessing' }
ButtonAdapterTouchBarRudesheim class >> adaptingName [
	^ #ButtonAdapter.
]

{ #category : 'building' }
ButtonAdapterTouchBarRudesheim >> buildWidget [
	|
		identifier
		item
	|

	identifier := self bridge newIdentifier.

	item :=
	(
		Rudesheim ObjectiveC Class
			named:	'NSButtonTouchBarItem'
	) alloc
		initWithIdentifier:	identifier.

	item
		setTitle:	self presenter label asString.

	self bridge
		wire:	item
		onAction:
		[ :aSenderExternalAddress |
			self presenter performAction.
		].

	self presenter
		whenLabelChangedDo:
		[ :aLabelString |
			item
				setTitle:	aLabelString asString.
		].

	^ Rudesheim TouchBar Widget
		identifier:	identifier
		item:	item.
]

{ #category : 'spec protocol' }
ButtonAdapterTouchBarRudesheim >> enabled: anEnabledBoolean [
	self widget item
		setEnabled:	anEnabledBoolean.
]
