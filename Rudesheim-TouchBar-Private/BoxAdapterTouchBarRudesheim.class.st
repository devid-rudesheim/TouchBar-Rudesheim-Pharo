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

{ #category : 'accessing' }
BoxAdapterTouchBarRudesheim >> adapter [
	"Spec2 asks every adapter for its adapter and accepts nil from a layout."
	^ nil.
]

{ #category : 'building' }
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

{ #category : 'building' }
BoxAdapterTouchBarRudesheim >> scrolledWidgetTouchBarRudesheimOwnedBy: aPresenterSpPresenter
selector: aSelectorSymbol [
	"A box layout scrolled directly, without a presenter of its own."
	^ self widget.
]

{ #category : 'testing' }
BoxAdapterTouchBarRudesheim >> isSpLayout [
	^ true.
]

{ #category : 'accessing' }
BoxAdapterTouchBarRudesheim >> layout [
	^ layout.
]

{ #category : 'layout' }
BoxAdapterTouchBarRudesheim >> layout: aLayoutSpBoxLayout [
	aLayoutSpBoxLayout isVertical
		ifTrue:
		[
			^ Rudesheim TouchBar UnsupportedLayoutError new signal.
		].

	layout := aLayoutSpBoxLayout.
]
