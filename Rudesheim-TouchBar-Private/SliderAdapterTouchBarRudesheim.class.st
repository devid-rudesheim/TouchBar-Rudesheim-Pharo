"
Adapts SpSliderPresenter as an NSSliderTouchBarItem. Dragging the slider sets the value of the presenter; a new value of the presenter moves the slider.
"
Class {
	#name : 'SliderAdapterTouchBarRudesheim',
	#superclass : 'AbstractAdapterTouchBarRudesheim',
	#category : 'Rudesheim-TouchBar-Private-Adapter',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Adapter'
}

{ #category : 'accessing' }
SliderAdapterTouchBarRudesheim class >> adaptingName [
	^ #SliderAdapter.
]

{ #category : 'building' }
SliderAdapterTouchBarRudesheim >> buildWidget [
	|
		identifier
		item
		slider
	|

	identifier := self bridge newIdentifier.

	item :=
	(
		Rudesheim ObjectiveC Class
			named:	'NSSliderTouchBarItem'
	) alloc
		initWithIdentifier:	identifier.

	slider := item slider.

	"Objective-C takes doubles, and the bridge does not convert integers."
	slider
		setMinValue:	self presenter min asFloat;
		setMaxValue:	self presenter max asFloat;
		setDoubleValue:	self presenter value asFloat.

	self presenter label
		ifNotNil:
		[ :aLabelString |
			item
				setLabel:	aLabelString asString.
		].

	self bridge
		wire:	item
		onAction:
		[ :aSenderExternalAddress |
			self presenter
				value:	slider doubleValue.
		].

	self presenter
		whenValueChangedDo:
		[ :aValueNumber |
			slider
				setDoubleValue:	aValueNumber asFloat.
		].

	^ Rudesheim TouchBar Widget
		identifier:	identifier
		item:	item.
]
