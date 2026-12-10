import { Theme, ThemeSelectorService } from './theme-selector.service';
import { CommonModule } from '@angular/common';
import { Component, ChangeDetectionStrategy } from '@angular/core';

@Component({
  standalone: true,
  selector: 'app-theme-selector',
  // Define dependencies
  imports: [CommonModule],
  // Define styles
  templateUrl: './theme-selector.component.html',
  changeDetection: ChangeDetectionStrategy.Default,
  styleUrl: './theme-selector.component.scss',
})
export class ThemeSelectorComponent {
  // Bind component to logic
  public readonly theme$ = this.themeSelectorService.theme$;

  // Dependency injection
  constructor(protected themeSelectorService: ThemeSelectorService) {}

  public setTheme(theme: Theme) {
    // Emit theme value
    this.theme$.next(theme);
  }
}
