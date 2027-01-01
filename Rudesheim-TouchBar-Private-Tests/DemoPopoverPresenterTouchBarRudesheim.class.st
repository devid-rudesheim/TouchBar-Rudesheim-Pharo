"
A Touch Bar with one popover that folds away a DemoPresenterTouchBarRudesheim, for the tests.
"
Class {
	#name : 'DemoPopoverPresenterTouchBarRudesheim',
	#superclass : 'PresenterTouchBarRudesheim',
	#instVars : [
		'popover',
		'contentPresenter'
	],
	#category : 'Rudesheim-TouchBar-Private-Tests-Demo',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Demo'
}

{ #category : 'accessing' }
DemoPopoverPresenterTouchBarRudesheim >> contentPresenter [
	^ contentPresenter.
]

{ #category : 'accessing' }
DemoPopoverPresenterTouchBarRudesheim >> contentPresenter: aContentDemoPresenterTouchBarRudesheim [
	contentPresenter := aContentDemoPresenterTouchBarRudesheim assertNotNilRudesheim.
]

{ #category : 'layout' }
DemoPopoverPresenterTouchBarRudesheim >> defaultLayout [
	^ SpBoxLayout newLeftToRight
		add:	self popover;
		yourself.
]

{ #category : 'initialization' }
DemoPopoverPresenterTouchBarRudesheim >> initializePresenters [
	self
		contentPresenter:
		(
			self
				instantiate:	Rudesheim TouchBar Presenter Demo
		);
		popover:
		(
			self
				instantiate:	Rudesheim TouchBar Presenter Popover
		).

	self popover
		label:	'More';
		presenter:	self contentPresenter.
]

{ #category : 'accessing' }
DemoPopoverPresenterTouchBarRudesheim >> popover [
	^ popover.
]

{ #category : 'accessing' }
DemoPopoverPresenterTouchBarRudesheim >> popover: aPopoverPopoverPresenterTouchBarRudesheim [
	popover := aPopoverPopoverPresenterTouchBarRudesheim assertNotNilRudesheim.
]
