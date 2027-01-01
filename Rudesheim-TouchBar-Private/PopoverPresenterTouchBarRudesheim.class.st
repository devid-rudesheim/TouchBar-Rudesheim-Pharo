"
A Touch Bar item that folds a child presenter away: it shows #label, and a tap on it shows #presenter in place of the Touch Bar, until the close button of the popover or #dismiss. The child stays shown while its items are used, and it can close the popover with `self owner dismiss`.

Use `self instantiate: Rudesheim TouchBar Presenter Popover` and lay it out like any other presenter. A popover cannot be inside the child of another popover.
"
Class {
	#name : 'PopoverPresenterTouchBarRudesheim',
	#superclass : 'SpAbstractWidgetPresenter',
	#instVars : [
		'#label => ObservableSlot',
		'#presenter => ObservableSlot'
	],
	#category : 'Rudesheim-TouchBar-Private-Presenter',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Presenter'
}

{ #category : 'specs' }
PopoverPresenterTouchBarRudesheim class >> adapterName [
	^ #TouchBarPopoverAdapter.
]

{ #category : 'defaults' }
PopoverPresenterTouchBarRudesheim >> defaultLabel [
	^ ''.
]

{ #category : 'actions' }
PopoverPresenterTouchBarRudesheim >> dismiss [
	self adapter dismiss.
]

{ #category : 'accessing' }
PopoverPresenterTouchBarRudesheim >> label [
	^ label
		ifNil:
		[
			label := self defaultLabel assertNotNilRudesheim.
		].
]

{ #category : 'accessing' }
PopoverPresenterTouchBarRudesheim >> label: aLabelString [
	label := aLabelString assertNotNilRudesheim.
]

{ #category : 'actions' }
PopoverPresenterTouchBarRudesheim >> popup [
	self adapter popup.
]

{ #category : 'accessing' }
PopoverPresenterTouchBarRudesheim >> presenter [
	^ presenter.
]

{ #category : 'accessing' }
PopoverPresenterTouchBarRudesheim >> presenter: aContentSpPresenter [
	aContentSpPresenter
		owner:	self.

	presenter := aContentSpPresenter assertNotNilRudesheim.
]

{ #category : 'events' }
PopoverPresenterTouchBarRudesheim >> whenLabelChangedDo: aChangeBlockClosure [
	self
		property:	#label
		whenChangedDo:	aChangeBlockClosure.
]

{ #category : 'events' }
PopoverPresenterTouchBarRudesheim >> whenPresenterChangedDo: aChangeBlockClosure [
	self
		property:	#presenter
		whenChangedDo:	aChangeBlockClosure.
]
