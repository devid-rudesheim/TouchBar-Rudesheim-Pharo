"
Adapts SpBoxLayout: its presenters become the items of one Touch Bar, left to right.
"
Class {
	#name : 'BoxAdapterTouchBarRudesheim',
	#superclass : 'AbstractAdapterTouchBarRudesheim',
	#instVars : [
		'layout'
	],
	#category : 'Rudesheim-TouchBar-Private-Adapter',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Adapter'
}

{ #category : 'accessing' }
BoxAdapterTouchBarRudesheim class >> adaptingName [
	^ #BoxAdapter.
]

{ #category : 'accessing' }
BoxAdapterTouchBarRudesheim >> adapter [
	"Spec2 asks every adapter for its adapter and accepts nil from a layout."
	^ nil.
]

{ #category : 'layout' }
BoxAdapterTouchBarRudesheim >> add: aPresenterSpPresenter
constraints: aConstraintsObject [
	|
		child
	|

	aPresenterSpPresenter
		owner:	self model.

	child :=
		aPresenterSpPresenter
			buildWithSelector:	aConstraintsObject spec.

	self widget
		add:	child.

	^ child.
]

{ #category : 'factory' }
BoxAdapterTouchBarRudesheim >> buildWidget [
	^ Rudesheim TouchBar ContainerWidget new.
]

{ #category : 'building' }
BoxAdapterTouchBarRudesheim >> buildWithLayout: aSpecLayoutObject [
	^ self widget.
]

{ #category : 'building' }
BoxAdapterTouchBarRudesheim >> buildWithSelector: aSelectorSymbol [
	^ self widget.
]

{ #category : 'accessing' }
BoxAdapterTouchBarRudesheim >> children [
	^ self widget children.
]

{ #category : 'testing' }
BoxAdapterTouchBarRudesheim >> isSpLayout [
	^ true.
]

{ #category : 'accessing' }
BoxAdapterTouchBarRudesheim >> layout [
	^ layout.
]

{ #category : 'protocol' }
BoxAdapterTouchBarRudesheim >> layout: aLayoutSpBoxLayout [
	aLayoutSpBoxLayout isVertical
		ifTrue:
		[
			^ Rudesheim TouchBar Error UnsupportedLayout signal.
		].

	layout := aLayoutSpBoxLayout assertNotNilRudesheim.
]

{ #category : 'building' }
BoxAdapterTouchBarRudesheim >> scrolledWidgetTouchBarRudesheimOwnedBy: aPresenterSpPresenter
selector: aSelectorSymbol [
	"A box layout scrolled directly, without a presenter of its own."
	^ self widget.
]
