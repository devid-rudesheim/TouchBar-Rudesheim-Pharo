# Rudesheim Touch Bar for Pharo

[![Unit Tests](https://github.com/devid-rudesheim/TouchBar-Rudesheim-Pharo/actions/workflows/tests.yml/badge.svg)](https://github.com/devid-rudesheim/TouchBar-Rudesheim-Pharo/actions/workflows/tests.yml)

[![Pharo 13](https://img.shields.io/badge/Pharo-13-informational)](https://pharo.org)

> **Note:** macOS only, and only on a Mac with a Touch Bar. The package is a work in progress.

Rudesheim Touch Bar is a Spec2 backend, `#TouchBar`, that shows Spec2 presenters on the Touch Bar of the
running application. A button and a slider presenter are laid out in a left-to-right `SpBoxLayout`; a tap or
a drag reaches the presenter, and a change made in Pharo (a new label, a new value) is passed on to the Touch
Bar. The Objective-C side is reached through
[Objective-C-Rudesheim-Pharo](https://github.com/devid-rudesheim/Objective-C-Rudesheim-Pharo).

## Installation

```smalltalk
Metacello new
	baseline: 'RudesheimTouchBar';
	repository: 'github://devid-rudesheim/TouchBar-Rudesheim-Pharo:develop';
	load
```

## Usage

Subclass `Rudesheim TouchBar Presenter`, build the presenters, and open it with an application that uses the
`#TouchBar` backend. A `SpApplication` has one backend, so the Touch Bar needs an application of its own.

```smalltalk
| application presenter |
application := SpApplication new.
application useBackend: #TouchBar.
presenter := MyTouchBarPresenter newApplication: application.
presenter open.
```

```smalltalk
MyTouchBarPresenter >> initializePresenters [
	button := self newButton.
	button
		label: 'Hello';
		action: [ Transcript crShow: 'tapped' ].
	slider := self newSlider.
	slider
		min: 0;
		max: 100;
		value: 30
]

MyTouchBarPresenter >> defaultLayout [
	^ SpBoxLayout newLeftToRight
		add: button;
		add: slider;
		yourself
]
```

The Touch Bar shown belongs to the frontmost application, so bring Pharo to the front to see it.
`presenter close` removes the Touch Bar again.

## Namespace

```
Rudesheim TouchBar                   TouchBarRudesheim
  Presenter                          PresenterTouchBarRudesheim
  Backend                            BackendTouchBarRudesheim
  Configuration                      ConfigurationTouchBarRudesheim
  AdapterBindings                    AdapterBindingsTouchBarRudesheim
  AbstractAdapter                    AbstractAdapterTouchBarRudesheim
    BoxAdapter                       BoxAdapterTouchBarRudesheim
    ButtonAdapter                    ButtonAdapterTouchBarRudesheim
    SliderAdapter                    SliderAdapterTouchBarRudesheim
  Widget                             WidgetTouchBarRudesheim
    ContainerWidget                  ContainerWidgetTouchBarRudesheim
  Bridge                             BridgeTouchBarRudesheim
  ActionTarget                       ActionTargetTouchBarRudesheim
  Error                              ErrorTouchBarRudesheim
    TargetClassError                 TargetClassErrorTouchBarRudesheim
    UnsupportedLayoutError           UnsupportedLayoutErrorTouchBarRudesheim
```

`Rudesheim TouchBar` resolves to `TouchBarRudesheim`, following the same `<role><parent>` naming convention as
`Rudesheim ObjectiveC` (see [Objective-C-Rudesheim-Pharo](https://github.com/devid-rudesheim/Objective-C-Rudesheim-Pharo)).

## Not supported yet

- Presenters other than buttons and sliders (label, stepper, picker, popover, scrubber, color picker); other
  presenters fall back to the Spec2 stub adapters and show nothing.
- Vertical box layouts (`UnsupportedLayoutError`), nested boxes, `constraints isExpand`.
- Switching the Touch Bar per window.
- Presenters made for the Touch Bar only, for parts that have no counterpart in Spec2.

## Requirements

- Pharo 13 with Spec2 and Metacello, on macOS.

## Dependencies

The baseline loads these repositories:

- `RudesheimObjectiveC`: `github://devid-rudesheim/Objective-C-Rudesheim-Pharo:develop`

## Groups

- `#core`: `Rudesheim-TouchBar-Private`, `Rudesheim-TouchBar`
- `#tests`: `Rudesheim-TouchBar-Private-Tests`
- `#default`: `#core`

## Development

Load the `tests` group to run the unit tests. The tests that need the Objective-C runtime are skipped on
platforms other than macOS.

```smalltalk
Metacello new
	baseline: 'RudesheimTouchBar';
	repository: 'github://devid-rudesheim/TouchBar-Rudesheim-Pharo:develop';
	load: #('tests')
```
