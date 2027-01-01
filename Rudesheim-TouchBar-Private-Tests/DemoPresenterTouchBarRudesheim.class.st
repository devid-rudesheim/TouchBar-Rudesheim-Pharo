"
A Touch Bar with a button and a slider, for the tests. It counts the button actions and keeps the last value of the slider.
"
Class {
	#name : 'DemoPresenterTouchBarRudesheim',
	#superclass : 'PresenterTouchBarRudesheim',
	#instVars : [
		'button',
		'slider',
		'actionCount',
		'sliderValue'
	],
	#category : 'Rudesheim-TouchBar-Private-Tests-Demo',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Demo'
}

{ #category : 'accessing' }
DemoPresenterTouchBarRudesheim >> actionCount [
	^ actionCount
		ifNil:
		[
			actionCount := self defaultActionCount assertNotNilRudesheim.
		].
]

{ #category : 'accessing' }
DemoPresenterTouchBarRudesheim >> actionCount: anActionCountInteger [
	actionCount := anActionCountInteger assertNotNilRudesheim.
]

{ #category : 'accessing' }
DemoPresenterTouchBarRudesheim >> button [
	^ button.
]

{ #category : 'accessing' }
DemoPresenterTouchBarRudesheim >> button: aButtonSpButtonPresenter [
	button := aButtonSpButtonPresenter assertNotNilRudesheim.
]

{ #category : 'defaults' }
DemoPresenterTouchBarRudesheim >> defaultActionCount [
	^ 0.
]

{ #category : 'layout' }
DemoPresenterTouchBarRudesheim >> defaultLayout [
	^ SpBoxLayout newLeftToRight
		add:	self button;
		add:	self slider;
		yourself.
]

{ #category : 'initialization' }
DemoPresenterTouchBarRudesheim >> initializePresenters [
	self
		button:	self newButton;
		slider:	self newSlider.

	self button
		label:	'Hello';
		action:
		[
			self
				actionCount:	self actionCount + 1.
		].

	self slider
		min:	0;
		max:	100;
		value:	30;
		label:	'Volume';
		whenValueChangedDo:
		[ :aValueNumber |
			self
				sliderValue:	aValueNumber.
		].
]

{ #category : 'accessing' }
DemoPresenterTouchBarRudesheim >> slider [
	^ slider.
]

{ #category : 'accessing' }
DemoPresenterTouchBarRudesheim >> slider: aSliderSpSliderPresenter [
	slider := aSliderSpSliderPresenter assertNotNilRudesheim.
]

{ #category : 'accessing' }
DemoPresenterTouchBarRudesheim >> sliderValue [
	^ sliderValue.
]

{ #category : 'accessing' }
DemoPresenterTouchBarRudesheim >> sliderValue: aSliderValueNumber [
	sliderValue := aSliderValueNumber assertNotNilRudesheim.
]
