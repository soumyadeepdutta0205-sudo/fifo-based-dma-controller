---
marp: true
theme: default
paginate: true
size: 16:9
style: |
  /* SLIDE 1 — FIFO DMA COVER */

  section.cover {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  section.cover::before {
    content: "";
    position: absolute;
    width: 430px;
    height: 430px;
    right: -180px;
    top: -180px;
    border-radius: 50%;
    background: #E6F2EF;
  }

  .cover-project {
    position: absolute;
    left: 85px;
    top: 85px;
    font-size: 17px;
    font-weight: bold;
    letter-spacing: 4px;
    color: #0F9D8A;
  }

  .cover-title {
    position: absolute;
    left: 85px;
    top: 165px;
    font-size: 68px;
    line-height: 1.02;
    font-weight: 800;
    letter-spacing: -2px;
    color: #172A32;
  }

  .cover-title span {
    color: #0F9D8A;
  }

  .cover-subtitle {
    position: absolute;
    left: 88px;
    top: 330px;
    font-size: 21px;
    line-height: 1.45;
    color: #53656C;
  }

  .cover-line {
    position: absolute;
    left: 88px;
    top: 415px;
    width: 85px;
    height: 5px;
    background: #D49A32;
  }

  .cover-details {
    position: absolute;
    left: 88px;
    right: 75px;
    bottom: 65px;
    display: flex;
    gap: 45px;
  }

  .cover-detail {
    flex: 1;
    min-width: 0;
  }

  .cover-label {
    font-size: 11px;
    font-weight: bold;
    letter-spacing: 2px;
    color: #829197;
    margin-bottom: 9px;
  }

  .cover-value {
    font-size: 15px;
    line-height: 1.5;
    color: #263B43;
  }

  .cover-name {
    font-weight: bold;
  }

  .cover-reg {
    color: #0F9D8A;
    font-weight: bold;
  }

  .cover-side {
    position: absolute;
    right: 35px;
    top: 275px;
    writing-mode: vertical-rl;
    transform: rotate(180deg);
    font-size: 10px;
    letter-spacing: 3px;
    color: #8BA9A4;
    font-weight: bold;
  }
  
  /* SLIDE 2 — PROJECT OVERVIEW */

  section.overview {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .overview-title {
    position: absolute;
    left: 75px;
    top: 48px;
    font-size: 40px;
    font-weight: 800;
    color: #23496B;
  }

  .overview-subtitle {
    position: absolute;
    left: 78px;
    top: 105px;
    font-size: 17px;
    color: #66777E;
  }

  .overview-grid {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 175px;
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 22px;
  }

  .overview-card {
    height: 175px;
    padding: 22px 24px;
    box-sizing: border-box;
    background: #FFFFFF;
    border-top: 4px solid #0F9D8A;
    box-shadow: 0 4px 15px rgba(30, 50, 60, 0.06);
  }

  .overview-card:nth-child(2) {
    border-top-color: #D49A32;
  }

  .overview-card:nth-child(3) {
    border-top-color: #23496B;
  }

  .overview-card:nth-child(4) {
    border-top-color: #0F9D8A;
  }

  .overview-card h2 {
    margin: 0 0 13px 0;
    font-size: 21px;
    color: #23496B;
  }

  .overview-card p {
    margin: 0;
    font-size: 16px;
    line-height: 1.45;
    color: #53656C;
  }

  .overview-banner {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 570px;
    padding: 19px 23px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 17px;
    line-height: 1.4;
    color: #34474F;
  }

  .overview-banner strong {
    color: #087F72;
  }

  .overview-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

    /* SLIDE 3 — SYSTEM ARCHITECTURE */

  section.architecture {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .architecture-title {
    position: absolute;
    left: 75px;
    top: 42px;
    font-size: 38px;
    font-weight: 800;
    color: #23496B;
  }

  .architecture-subtitle {
    position: absolute;
    left: 78px;
    top: 95px;
    font-size: 16px;
    color: #66777E;
  }

  .architecture-panel {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 155px;
    height: 112px;
    box-sizing: border-box;
    padding: 17px 22px;
    background: #FFFFFF;
    border-left: 5px solid #23496B;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.05);
  }

  .architecture-panel h2 {
    margin: 0 0 8px 0;
    font-size: 21px;
    color: #23496B;
  }

  .architecture-panel p {
    margin: 0;
    font-size: 16px;
    line-height: 1.4;
    color: #53656C;
  }

    .architecture-branches {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 285px;
    display: grid;
    grid-template-columns: 1fr 1fr 1fr;
    gap: 16px;
  }

  .architecture-card {
    height: 235px;
    box-sizing: border-box;
    padding: 19px 17px 55px;
    position: relative;
    background: #FFFFFF;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.05);
  }

  .architecture-card:nth-child(2) {
    border-top-color: #D49A32;
  }

  .architecture-card:nth-child(3) {
    border-top-color: #23496B;
  }

  .architecture-card h2 {
    margin: 0 0 12px 0;
    font-size: 20px;
    color: #23496B;
  }

  .architecture-card p {
    margin: 0 0 9px 0;
    font-size: 14px;
    line-height: 1.35;
    color: #53656C;
  }

  .architecture-tag {
    position: absolute;
    left: 17px;
    bottom: 14px;
    display: inline-block;
    padding: 6px 9px;
    background: #EAF2F0;
    color: #087F72;
    font-size: 11px;
    font-weight: 700;
  }

  .architecture-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

    /* SLIDE 4 — RTL IMPLEMENTATION */

  section.rtl-implementation {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .rtl-implementation-title {
    position: absolute;
    left: 75px;
    top: 42px;
    font-size: 36px;
    font-weight: 800;
    color: #23496B;
  }

  .rtl-implementation-subtitle {
    position: absolute;
    left: 78px;
    top: 95px;
    font-size: 16px;
    color: #66777E;
  }

  .rtl-implementation-grid {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 155px;
    display: grid;
    grid-template-columns: 1fr 1fr 1fr;
    gap: 16px;
  }

  .rtl-implementation-card {
    height: 310px;
    box-sizing: border-box;
    padding: 21px 18px;
    background: #FFFFFF;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.05);
  }

  .rtl-implementation-card:nth-child(2) {
    border-top-color: #D49A32;
  }

  .rtl-implementation-card:nth-child(3) {
    border-top-color: #23496B;
  }

  .rtl-implementation-card h2 {
    margin: 0 0 16px 0;
    font-size: 21px;
    color: #23496B;
  }

  .rtl-state {
    margin-bottom: 17px;
    padding: 10px 8px;
    text-align: center;
    background: #EAF2F0;
    color: #087F72;
    font-size: 15px;
    font-weight: 700;
  }

  .rtl-implementation-card:nth-child(2) .rtl-state {
    background: #FBF2DF;
    color: #946717;
  }

  .rtl-implementation-card:nth-child(3) .rtl-state {
    background: #E8EEF4;
    color: #23496B;
  }

  .rtl-implementation-card p {
    margin: 0 0 12px 0;
    font-size: 15px;
    line-height: 1.45;
    color: #53656C;
  }

  .rtl-implementation-card strong {
    color: #34474F;
  }

  .rtl-implementation-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 495px;
    padding: 19px 22px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 16px;
    line-height: 1.45;
    color: #44575E;
  }

  .rtl-implementation-takeaway strong {
    color: #087F72;
  }

  .rtl-implementation-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

    /* SLIDE 5 — SIMULATION SETUP */

  section.simulation-setup {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .simulation-title {
    position: absolute;
    left: 75px;
    top: 42px;
    font-size: 37px;
    font-weight: 800;
    color: #23496B;
  }

  .simulation-subtitle {
    position: absolute;
    left: 78px;
    top: 98px;
    font-size: 16px;
    color: #66777E;
  }

  .simulation-grid {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 165px;
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
  }

  .simulation-card {
    height: 155px;
    box-sizing: border-box;
    padding: 20px 22px;
    background: #FFFFFF;
    border-top: 4px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.05);
  }

  .simulation-card:nth-child(2) {
    border-top-color: #D49A32;
  }

  .simulation-card:nth-child(3) {
    border-top-color: #23496B;
  }

  .simulation-card:nth-child(4) {
    border-top-color: #0F9D8A;
  }

  .simulation-card h2 {
    margin: 0 0 12px;
    font-size: 21px;
    color: #23496B;
  }

  .simulation-card p {
    margin: 0;
    font-size: 15px;
    line-height: 1.45;
    color: #53656C;
  }

  .simulation-banner {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 525px;
    padding: 19px 22px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 16px;
    line-height: 1.45;
    color: #44575E;
  }

  .simulation-banner strong {
    color: #087F72;
  }

  .simulation-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

    /* SLIDE 6 — BASIC DMA WAVEFORM */

  section.basic-waveform {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .basic-waveform-title {
    position: absolute;
    left: 75px;
    top: 42px;
    font-size: 38px;
    font-weight: 800;
    color: #23496B;
  }

  .basic-waveform-subtitle {
    position: absolute;
    left: 78px;
    top: 98px;
    font-size: 16px;
    color: #66777E;
  }

  .basic-waveform-image {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 155px;
    height: 330px;
    box-sizing: border-box;
    padding: 12px;
    background: #FFFFFF;
    border: 1px solid #D8E1DF;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.05);
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .basic-waveform-image img {
    width: 100%;
    height: 100%;
    object-fit: contain;
  }

  .basic-waveform-caption {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 510px;
    padding: 17px 21px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 16px;
    line-height: 1.45;
    color: #44575E;
  }

  .basic-waveform-caption strong {
    color: #087F72;
  }

  .basic-waveform-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

    /* SLIDE 7 — BURST DMA WAVEFORM */

  section.burst-waveform {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .burst-waveform-title {
    position: absolute;
    left: 75px;
    top: 42px;
    font-size: 38px;
    font-weight: 800;
    color: #23496B;
  }

  .burst-waveform-subtitle {
    position: absolute;
    left: 78px;
    top: 98px;
    font-size: 16px;
    color: #66777E;
  }

  .burst-waveform-image {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 155px;
    height: 330px;
    box-sizing: border-box;
    padding: 12px;
    background: #FFFFFF;
    border: 1px solid #D8E1DF;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.05);
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .burst-waveform-image img {
    width: 100%;
    height: 100%;
    object-fit: contain;
  }

  .burst-waveform-caption {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 510px;
    padding: 17px 21px;
    box-sizing: border-box;
    background: #FBF2DF;
    border-left: 5px solid #D49A32;
    font-size: 16px;
    line-height: 1.45;
    color: #44575E;
  }

  .burst-waveform-caption strong {
    color: #946717;
  }

  .burst-waveform-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

    /* SLIDE 8 — FIFO DMA WAVEFORM */

  section.fifo-waveform {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .fifo-waveform-title {
    position: absolute;
    left: 75px;
    top: 42px;
    font-size: 38px;
    font-weight: 800;
    color: #23496B;
  }

  .fifo-waveform-subtitle {
    position: absolute;
    left: 78px;
    top: 98px;
    font-size: 16px;
    color: #66777E;
  }

  .fifo-waveform-image {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 155px;
    height: 330px;
    box-sizing: border-box;
    padding: 12px;
    background: #FFFFFF;
    border: 1px solid #D8E1DF;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.05);
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .fifo-waveform-image img {
    width: 100%;
    height: 100%;
    object-fit: contain;
  }

  .fifo-waveform-caption {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 510px;
    padding: 17px 21px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 16px;
    line-height: 1.45;
    color: #44575E;
  }

  .fifo-waveform-caption strong {
    color: #087F72;
  }

  .fifo-waveform-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

    /* SLIDE 9 — PERFORMANCE COMPARISON */

  section.performance-comparison {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .performance-title {
    position: absolute;
    left: 75px;
    top: 42px;
    font-size: 36px;
    font-weight: 800;
    color: #23496B;
  }

  .performance-subtitle {
    position: absolute;
    left: 78px;
    top: 98px;
    font-size: 16px;
    color: #66777E;
  }

    .performance-table {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 175px;
    width: auto;
    display: block;
    background: transparent;
    box-shadow: none;
    border-collapse: separate;
  }

  .performance-table thead,
  .performance-table tbody {
    display: block;
    width: 100%;
  }

  .performance-table tr {
    display: grid;
    grid-template-columns: 30% 25% 45%;
    width: 100%;
  }

  .performance-table th,
  .performance-table td {
    display: block;
    width: auto;
    box-sizing: border-box;
    padding: 17px 15px;
    font-size: 17px;
    text-align: left;
    overflow-wrap: anywhere;
    border: 1px solid #D8E1DF;
  }

  .performance-table th {
    background: #23496B;
    color: #FFFFFF;
  }

  .performance-table td {
    background: #FFFFFF;
    color: #44575E;
  }

  .performance-table tbody tr:last-child td {
    background: #EAF2F0;
    color: #087F72;
    font-weight: 700;
  }



  .performance-highlight {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 430px;
    padding: 22px 24px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 18px;
    line-height: 1.5;
    color: #44575E;
  }

  .performance-highlight strong {
    color: #087F72;
  }

  .performance-caveat {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 535px;
    font-size: 13px;
    line-height: 1.4;
    color: #66777E;
  }

  .performance-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

    /* SLIDE 10 — 8-WORD PERFORMANCE */

  section.performance-8 {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .performance-8-title {
    position: absolute;
    left: 75px;
    top: 42px;
    font-size: 36px;
    font-weight: 800;
    color: #23496B;
  }

  .performance-8-subtitle {
    position: absolute;
    left: 78px;
    top: 98px;
    font-size: 16px;
    color: #66777E;
  }

  .performance-8-grid {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 175px;
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 18px;
  }

  .performance-8-card {
    min-height: 215px;
    box-sizing: border-box;
    padding: 23px 20px;
    background: #FFFFFF;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.05);
  }

  .performance-8-card:nth-child(2) {
    border-top-color: #D49A32;
  }

  .performance-8-card:nth-child(3) {
    border-top-color: #23496B;
    background: #EAF2F0;
  }

  .performance-8-card h2 {
    margin: 0 0 20px;
    font-size: 21px;
    color: #23496B;
  }

  .performance-8-metric {
    margin-bottom: 13px;
    font-size: 15px;
    color: #66777E;
  }

  .performance-8-value {
    font-size: 34px;
    font-weight: 800;
    color: #23496B;
  }

  .performance-8-card:nth-child(3) .performance-8-value {
    color: #087F72;
  }

  .performance-8-throughput {
    margin-top: 13px;
    font-size: 15px;
    color: #53656C;
  }

  .performance-8-result {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 440px;
    padding: 21px 24px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 17px;
    line-height: 1.5;
    color: #44575E;
  }

  .performance-8-result strong {
    color: #087F72;
  }

  .performance-8-note {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 535px;
    font-size: 13px;
    line-height: 1.4;
    color: #66777E;
  }

  .performance-8-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

    /* SLIDE 10 — 32-WORD SIMULATION EVIDENCE */

  section.performance-evidence-32 {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .evidence32-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .evidence32-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

  .evidence32-grid {
    position: absolute;
    left: 65px;
    right: 65px;
    top: 145px;
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 18px;
  }

  .evidence32-card {
    height: 365px;
    box-sizing: border-box;
    padding: 15px;
    background: #FFFFFF;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.06);
  }

  .evidence32-card:nth-child(2) {
    border-top-color: #D49A32;
  }

  .evidence32-card:nth-child(3) {
    border-top-color: #23496B;
  }

  .evidence32-card h2 {
    margin: 0 0 12px;
    font-size: 19px;
    color: #23496B;
  }

  .evidence32-image {
    width: 100%;
    height: 295px;
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    background: #FFFFFF;
  }

  .evidence32-image img {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: contain;
  }

  .evidence32-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 535px;
    padding: 15px 20px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 15px;
    line-height: 1.4;
    color: #44575E;
  }

  .evidence32-takeaway strong {
    color: #087F72;
  }

  .evidence32-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

    /* SLIDE 11 — 8-WORD PERFORMANCE */

  section.performance-8 {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .performance-8-title {
    position: absolute;
    left: 75px;
    top: 42px;
    font-size: 36px;
    font-weight: 800;
    color: #23496B;
  }

  .performance-8-subtitle {
    position: absolute;
    left: 78px;
    top: 98px;
    font-size: 16px;
    color: #66777E;
  }

  .performance-8-grid {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 180px;
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 18px;
  }

  .performance-8-card {
    height: 225px;
    box-sizing: border-box;
    padding: 23px 20px;
    background: #FFFFFF;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.05);
  }

  .performance-8-card:nth-child(2) {
    border-top-color: #D49A32;
  }

  .performance-8-card:nth-child(3) {
    border-top-color: #23496B;
    background: #EAF2F0;
  }

  .performance-8-card h2 {
    margin: 0 0 20px;
    font-size: 21px;
    color: #23496B;
  }

  .performance-8-metric {
    margin-bottom: 8px;
    font-size: 15px;
    color: #66777E;
  }

  .performance-8-value {
    font-size: 38px;
    font-weight: 800;
    color: #23496B;
  }

  .performance-8-card:nth-child(3) .performance-8-value {
    color: #087F72;
  }

  .performance-8-throughput {
    margin-top: 12px;
    font-size: 15px;
    color: #53656C;
  }

  .performance-8-result {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 455px;
    padding: 21px 24px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 17px;
    line-height: 1.5;
    color: #44575E;
  }

  .performance-8-result strong {
    color: #087F72;
  }

  .performance-8-note {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 550px;
    font-size: 13px;
    line-height: 1.4;
    color: #66777E;
  }

  .performance-8-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

    /* SLIDE 12 — 8-WORD SIMULATION EVIDENCE */

  section.performance-evidence-8 {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .evidence8-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .evidence8-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

  .evidence8-grid {
    position: absolute;
    left: 65px;
    right: 65px;
    top: 145px;
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 18px;
  }

  .evidence8-card {
    height: 365px;
    box-sizing: border-box;
    padding: 15px;
    background: #FFFFFF;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.06);
  }

  .evidence8-card:nth-child(2) {
    border-top-color: #D49A32;
  }

  .evidence8-card:nth-child(3) {
    border-top-color: #23496B;
  }

  .evidence8-card h2 {
    margin: 0 0 12px;
    font-size: 19px;
    color: #23496B;
  }

  .evidence8-image {
    width: 100%;
    height: 295px;
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    background: #FFFFFF;
  }

  .evidence8-image img {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: contain;
  }

  .evidence8-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 535px;
    padding: 15px 20px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 15px;
    line-height: 1.4;
    color: #44575E;
  }

  .evidence8-takeaway strong {
    color: #087F72;
  }

  .evidence8-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

  
  /* SLIDE 13 — SYNTHESIS RESULTS */

  section.synthesis {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .synthesis-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .synthesis-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

  .synthesis-grid {
    position: absolute;
    left: 75px;
    right: 75px;
    top: 155px;
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 18px 22px;
  }

  .synthesis-card {
    height: 145px;
    box-sizing: border-box;
    padding: 20px 24px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-left: 5px solid #0F9D8A;
    border-radius: 9px;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.06);
  }

  .synthesis-card:nth-child(2) {
    border-left-color: #D49A32;
  }

  .synthesis-card:nth-child(3) {
    border-left-color: #23496B;
  }

  .synthesis-card:nth-child(4) {
    border-left-color: #0F9D8A;
  }

  .synthesis-number {
    font-size: 35px;
    line-height: 1.15;
    font-weight: 800;
    color: #23496B;
    margin-bottom: 10px;
  }

  .synthesis-label {
    font-size: 16px;
    line-height: 1.35;
    color: #52646A;
  }

  .synthesis-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 535px;
    padding: 15px 20px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 15px;
    line-height: 1.4;
    color: #44575E;
  }

  .synthesis-takeaway strong {
    color: #087F72;
  }

  .synthesis-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

  
  /* SLIDE 14 — FLOORPLANNING & PIN PLACEMENT */

  section.floorplan {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .floorplan-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .floorplan-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

  
  .floorplan-panel {
    position: absolute;
    left: 65px;
    top: 145px;
    width: 850px;
    height: 535px;
    box-sizing: border-box;
    padding: 8px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.06);
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
  }

  .floorplan-panel img {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: contain;
  }




  .floorplan-stats {
    position: absolute;
    left: 940px;
    right: 65px;
    top: 145px;
    display: grid;
    grid-template-columns: 1fr;
    gap: 18px;
  }

  .floorplan-stat {
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-left: 5px solid #0F9D8A;
    padding: 20px 18px;
    min-height: 115px;
    box-sizing: border-box;
  }

  .floorplan-stat:nth-child(2) {
    border-left-color: #D49A32;
  }

  .floorplan-stat:nth-child(3) {
    border-left-color: #23496B;
  }

  .floorplan-number {
    font-size: 27px;
    font-weight: 800;
    color: #23496B;
    margin-bottom: 8px;
  }

  .floorplan-label {
    font-size: 14px;
    line-height: 1.4;
    color: #52646A;
  }

  
  .floorplan-takeaway {
    position: absolute;
    left: 940px;
    right: 65px;
    top: 535px;
    padding: 16px 18px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 14px;
    line-height: 1.5;
    color: #44575E;
  }

  .floorplan-takeaway strong {
    color: #087F72;
  }

  .floorplan-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

  
  /* SLIDE 15 — PLACEMENT, ROUTING & POWER NETWORK */

  section.placement-pdn {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .placement-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .placement-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

  .placement-image-panel {
    position: absolute;
    left: 65px;
    top: 145px;
    width: 850px;
    height: 535px;
    box-sizing: border-box;
    padding: 8px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.06);
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
  }

  .placement-image-panel img {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: contain;
  }

  .placement-stats {
    position: absolute;
    left: 940px;
    right: 65px;
    top: 145px;
    display: grid;
    grid-template-columns: 1fr;
    gap: 18px;
  }

  .placement-stat {
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-left: 5px solid #0F9D8A;
    padding: 19px 18px;
    min-height: 110px;
    box-sizing: border-box;
  }

  .placement-stat:nth-child(2) {
    border-left-color: #D49A32;
  }

  .placement-stat:nth-child(3) {
    border-left-color: #23496B;
  }

  .placement-number {
    font-size: 25px;
    font-weight: 800;
    color: #23496B;
    margin-bottom: 7px;
  }

  .placement-label {
    font-size: 14px;
    line-height: 1.4;
    color: #52646A;
  }

  .placement-takeaway {
    position: absolute;
    left: 940px;
    right: 65px;
    top: 535px;
    padding: 16px 18px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 14px;
    line-height: 1.5;
    color: #44575E;
  }

  .placement-takeaway strong {
    color: #087F72;
  }

  .placement-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

  
  /* SLIDE 16 — ROUTING & FINAL LAYOUT */

  section.routing-layout {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .routing-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .routing-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

  .routing-image-panel {
    position: absolute;
    left: 65px;
    top: 145px;
    width: 850px;
    height: 535px;
    box-sizing: border-box;
    padding: 8px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.06);
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
  }

  .routing-image-panel img {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: contain;
  }

  .routing-stats {
    position: absolute;
    left: 940px;
    right: 65px;
    top: 145px;
    display: grid;
    grid-template-columns: 1fr;
    gap: 18px;
  }

  .routing-stat {
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-left: 5px solid #0F9D8A;
    padding: 19px 18px;
    min-height: 110px;
    box-sizing: border-box;
  }

  .routing-stat:nth-child(2) {
    border-left-color: #D49A32;
  }

  .routing-stat:nth-child(3) {
    border-left-color: #23496B;
  }

  .routing-number {
    font-size: 25px;
    font-weight: 800;
    color: #23496B;
    margin-bottom: 7px;
  }

  .routing-label {
    font-size: 14px;
    line-height: 1.4;
    color: #52646A;
  }

  .routing-takeaway {
    position: absolute;
    left: 940px;
    right: 65px;
    top: 535px;
    padding: 16px 18px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 14px;
    line-height: 1.5;
    color: #44575E;
  }

  .routing-takeaway strong {
    color: #087F72;
  }

  .routing-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

  
  /* SLIDE 17 — TIMING ANALYSIS */

  section.timing-analysis {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .timing-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .timing-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

  .timing-grid {
    position: absolute;
    left: 75px;
    right: 75px;
    top: 155px;
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 20px 22px;
  }

  .timing-card {
    height: 145px;
    box-sizing: border-box;
    padding: 20px 24px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-left: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.06);
  }

  .timing-card:nth-child(2) {
    border-left-color: #D49A32;
  }

  .timing-card:nth-child(3) {
    border-left-color: #23496B;
  }

  .timing-card:nth-child(4) {
    border-left-color: #0F9D8A;
  }

  .timing-number {
    font-size: 34px;
    line-height: 1.2;
    font-weight: 800;
    color: #23496B;
    margin-bottom: 9px;
  }

  .timing-label {
    font-size: 16px;
    line-height: 1.4;
    color: #52646A;
  }

  .timing-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 500px;
    padding: 17px 20px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 15px;
    line-height: 1.5;
    color: #44575E;
  }

  .timing-takeaway strong {
    color: #087F72;
  }

  .timing-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

  
  /* SLIDE 18 — PHYSICAL VERIFICATION & LIMITATIONS */

  section.physical-verification {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .verification-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .verification-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

  .verification-grid {
    position: absolute;
    left: 75px;
    right: 75px;
    top: 145px;
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 18px 22px;
  }

  .verification-card {
    height: 145px;
    box-sizing: border-box;
    padding: 17px 21px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-left: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.06);
  }

  .verification-card:nth-child(2) {
    border-left-color: #D49A32;
  }

  .verification-card:nth-child(3) {
    border-left-color: #23496B;
  }

  .verification-card:nth-child(4) {
    border-left-color: #D49A32;
  }

  .verification-number {
    font-size: 30px;
    line-height: 1.2;
    font-weight: 800;
    color: #23496B;
    margin-bottom: 8px;
  }

  .verification-label {
    font-size: 15px;
    line-height: 1.4;
    color: #52646A;
  }

  .verification-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 490px;
    padding: 17px 20px;
    box-sizing: border-box;
    background: #F7EFE0;
    border-left: 5px solid #D49A32;
    font-size: 15px;
    line-height: 1.5;
    color: #44575E;
  }

  .verification-takeaway strong {
    color: #8A6118;
  }

  .verification-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

  /* SLIDE 19 — MAPPED STANDARD-CELL DISTRIBUTION */

  section.cell-distribution {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .cell-distribution-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .cell-distribution-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

    /* Chart on the left */

  .cell-distribution-chart {
    position: absolute;
    left: 78px;
    top: 145px;
    width: 940px;
    height: 365px;
    display: flex;
    align-items: center;
    justify-content: flex-start;
    box-sizing: border-box;
    overflow: hidden;
  }

  .cell-distribution-chart img {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: contain;
    object-position: left center;
    margin: 0;
  }

    /* Key observations panel on the right */

  .cell-distribution-observations {
    position: absolute;
    top: 145px;
    right: 78px;
    width: 315px;
    height: 365px;
    box-sizing: border-box;
    padding: 20px 18px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.06);
    overflow: hidden;
  }

  .cell-distribution-observations h2 {
    margin: 0 0 18px 0;
    font-size: 23px;
    line-height: 1.25;
    font-weight: 700;
    color: #23496B;
  }

  .cell-distribution-item {
    padding-bottom: 10px;
    margin-bottom: 10px;
    border-bottom: 1px solid #DCE5E1;
    min-width: 0;
  }

  .cell-distribution-item:last-of-type {
    margin-bottom: 10px;
  }

  .cell-distribution-label {
    font-size: 13px;
    line-height: 1.4;
    color: #66777E;
    margin-bottom: 6px;
    overflow-wrap: anywhere;
  }

  .cell-distribution-count {
    font-size: 24px;
    line-height: 1.2;
    font-weight: 800;
    color: #0F8F80;
    overflow-wrap: anywhere;
  }

  .cell-distribution-description {
    margin: 0;
    font-size: 12px;
    line-height: 1.45;
    color: #52646A;
    overflow-wrap: anywhere;
  }


  /* Engineering insight */

  .cell-distribution-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 540px;
    min-height: 68px;
    padding: 15px 20px;
    box-sizing: border-box;
    background: #E8F2EF;
    border-left: 5px solid #0F9D8A;
    font-size: 14px;
    line-height: 1.5;
    color: #44575E;
  }

  .cell-distribution-takeaway strong {
    color: #23496B;
  }

  /* Source note */

  .cell-distribution-source {
    position: absolute;
    left: 78px;
    bottom: 22px;
    font-size: 10px;
    color: #87959A;
  }

  /* Footer and page number */

  .cell-distribution-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

  .cell-distribution-page-number {
    position: absolute;
    right: 42px;
    bottom: 18px;
    font-size: 26px;
    color: #87959A;
  }

  /* SLIDE 20 — STANDARD-CELL PLACEMENT ANALYSIS */

  section.standard-cell-placement {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .standard-cell-placement-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .standard-cell-placement-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

  /* Placement layout on the left */

  .standard-cell-placement-visual {
    position: absolute;
    left: 75px;
    top: 145px;
    width: 720px;
    height: 390px;
    display: flex;
    align-items: center;
    justify-content: center;
    box-sizing: border-box;
    background: #101010;
    border: 1px solid #DCE5E1;
    overflow: hidden;
  }

  .standard-cell-placement-visual img {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: contain;
    object-position: center;
  }

  /* Analysis panel on the right */

  .standard-cell-placement-panel {
    position: absolute;
    top: 145px;
    right: 75px;
    width: 390px;
    height: 390px;
    box-sizing: border-box;
    padding: 20px 18px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.06);
    overflow: hidden;
  }

  .standard-cell-placement-panel h2 {
    margin: 0 0 18px 0;
    font-size: 23px;
    line-height: 1.25;
    font-weight: 700;
    color: #23496B;
  }

  .standard-cell-placement-item {
    padding-bottom: 12px;
    margin-bottom: 12px;
    border-bottom: 1px solid #DCE5E1;
  }

  .standard-cell-placement-label {
    margin-bottom: 5px;
    font-size: 15px;
    font-weight: 700;
    color: #0F8F80;
  }

  .standard-cell-placement-description {
    margin: 0;
    font-size: 13px;
    line-height: 1.45;
    color: #52646A;
    overflow-wrap: anywhere;
  }

  /* Engineering takeaway */

  .standard-cell-placement-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 555px;
    min-height: 62px;
    padding: 13px 18px;
    box-sizing: border-box;
    background: #E8F2EF;
    border-left: 5px solid #0F9D8A;
    font-size: 13px;
    line-height: 1.5;
    color: #44575E;
  }

  .standard-cell-placement-takeaway strong {
    color: #23496B;
  }

  /* Source note */

  .standard-cell-placement-source {
    position: absolute;
    left: 78px;
    bottom: 22px;
    font-size: 10px;
    color: #87959A;
  }

  /* SLIDE 21 — DETAILED ROUTING AND METAL INTERCONNECTS */

  section.detailed-routing {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .detailed-routing-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .detailed-routing-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

    .detailed-routing-visual {
    position: absolute;
    left: 75px;
    top: 145px;
    width: 970px;
    height: 385px;
    box-sizing: border-box;
    background: #101010;
    border: 1px solid #DCE5E1;
    overflow: hidden;
  }

  .detailed-routing-visual img {
    display: block;
    width: 125%;
    height: 100%;
    max-width: none;
    object-fit: cover;
    object-position: left center;
    transform: translateX(-12%);
  }




  /* Routing observations panel */

  .detailed-routing-panel {
    position: absolute;
    top: 145px;
    right: 75px;
    width: 315px;
    height: 385px;
    box-sizing: border-box;
    padding: 20px 18px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.06);
    overflow: hidden;
  }

  .detailed-routing-panel h2 {
    margin: 0 0 18px 0;
    font-size: 22px;
    line-height: 1.25;
    font-weight: 700;
    color: #23496B;
  }

  .detailed-routing-item {
    padding-bottom: 11px;
    margin-bottom: 11px;
    border-bottom: 1px solid #DCE5E1;
  }

  .detailed-routing-label {
    margin-bottom: 5px;
    font-size: 14px;
    font-weight: 700;
    color: #0F8F80;
  }

  .detailed-routing-description {
    margin: 0;
    font-size: 12px;
    line-height: 1.45;
    color: #52646A;
    overflow-wrap: anywhere;
  }

  /* Engineering takeaway */

  .detailed-routing-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 550px;
    min-height: 65px;
    padding: 14px 18px;
    box-sizing: border-box;
    background: #E8F2EF;
    border-left: 5px solid #0F9D8A;
    font-size: 13px;
    line-height: 1.5;
    color: #44575E;
  }

  .detailed-routing-takeaway strong {
    color: #23496B;
  }

  /* Source note */

  .detailed-routing-source {
    position: absolute;
    left: 78px;
    bottom: 22px;
    font-size: 10px;
    color: #87959A;
  }

  /* SLIDE 23 — DESIGN RULE CHECK: VIOLATION ANALYSIS */

  section.drc-analysis {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .drc-analysis-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .drc-analysis-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

    .drc-analysis-chart {
    position: absolute;
    left: 78px;
    top: 145px;
    width: 900px;
    height: 365px;
    display: flex;
    align-items: center;
    justify-content: flex-start;
    box-sizing: border-box;
    overflow: hidden;
  }

  .drc-analysis-chart img {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: contain;
    object-position: left center;
    margin: 0;
  }

    .drc-analysis-panel {
    position: absolute;
    top: 145px;
    right: 78px;
    width: 315px;
    height: 365px;
    box-sizing: border-box;
    padding: 18px 16px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-top: 5px solid #D49A32;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.06);
    overflow: visible;
  }

  .drc-analysis-panel h2 {
    margin: 0 0 12px 0;
    font-size: 22px;
    line-height: 1.2;
    font-weight: 700;
    color: #23496B;
  }

  .drc-analysis-total-label {
    margin-bottom: 2px;
    font-size: 13px;
    line-height: 1.4;
    color: #66777E;
  }

  .drc-analysis-total {
    margin-bottom: 12px;
    font-size: 38px;
    line-height: 1.1;
    font-weight: 800;
    color: #D49A32;
  }

  .drc-analysis-item {
    padding-bottom: 8px;
    margin-bottom: 8px;
    border-bottom: 1px solid #DCE5E1;
  }

  .drc-analysis-label {
    margin-bottom: 4px;
    font-size: 13px;
    line-height: 1.35;
    font-weight: 700;
    color: #23496B;
    overflow-wrap: anywhere;
  }

  .drc-analysis-description {
    margin: 0;
    font-size: 11px;
    line-height: 1.4;
    color: #52646A;
    overflow-wrap: anywhere;
  }


  /* Engineering takeaway */

  .drc-analysis-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 540px;
    min-height: 68px;
    padding: 14px 18px;
    box-sizing: border-box;
    background: #F8F0DF;
    border-left: 5px solid #D49A32;
    font-size: 13px;
    line-height: 1.5;
    color: #44575E;
  }

  .drc-analysis-takeaway strong {
    color: #23496B;
  }

  /* Source note */

  .drc-analysis-source {
    position: absolute;
    left: 78px;
    bottom: 22px;
    font-size: 10px;
    color: #87959A;
  }

  /* SLIDE 24 — DRC BREAKDOWN AND ROOT-CAUSE PRIORITIES */

  section.drc-breakdown {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .drc-breakdown-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .drc-breakdown-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

  /* Summary metric */

  .drc-breakdown-total {
    position: absolute;
    left: 78px;
    top: 145px;
    width: 245px;
    height: 150px;
    box-sizing: border-box;
    padding: 20px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-top: 5px solid #D49A32;
  }

  .drc-breakdown-total-label {
    margin-bottom: 8px;
    font-size: 14px;
    color: #66777E;
  }

  .drc-breakdown-total-value {
    font-size: 49px;
    line-height: 1.1;
    font-weight: 800;
    color: #D49A32;
  }

  .drc-breakdown-total-note {
    margin-top: 7px;
    font-size: 12px;
    color: #52646A;
  }

  /* Violation category cards */

  .drc-breakdown-categories {
    position: absolute;
    left: 350px;
    right: 78px;
    top: 145px;
    height: 325px;
    display: grid;
    grid-template-columns: 1fr 1fr;
    grid-template-rows: repeat(3, 1fr);
    gap: 12px;
    box-sizing: border-box;
  }

  .drc-breakdown-card {
    position: relative;
    box-sizing: border-box;
    padding: 15px 17px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-left: 4px solid #0F9D8A;
    overflow: hidden;
  }

  .drc-breakdown-card.primary {
    border-left-color: #D49A32;
  }

  .drc-breakdown-card-label {
    margin-bottom: 5px;
    font-size: 14px;
    font-weight: 700;
    color: #23496B;
  }

  .drc-breakdown-card-value {
    font-size: 27px;
    line-height: 1.1;
    font-weight: 800;
    color: #0F8F80;
  }

  .drc-breakdown-card.primary .drc-breakdown-card-value {
    color: #D49A32;
  }

  .drc-breakdown-card-note {
    margin-top: 5px;
    font-size: 12px;
    line-height: 1.35;
    color: #52646A;
  }

  /* Priority recommendation */

  .drc-breakdown-priority {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 500px;
    min-height: 100px;
    padding: 17px 20px;
    box-sizing: border-box;
    background: #E8F2EF;
    border-left: 5px solid #0F9D8A;
    font-size: 14px;
    line-height: 1.5;
    color: #44575E;
  }

  .drc-breakdown-priority strong {
    color: #23496B;
  }

  /* Source note */

  .drc-breakdown-source {
    position: absolute;
    left: 78px;
    bottom: 22px;
    font-size: 10px;
    color: #87959A;
  }

  /* SLIDE 25 — ANTENNA-RULE VERIFICATION */

  section.antenna-verification {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .antenna-verification-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .antenna-verification-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }

  /* Reported violation totals */

  .antenna-verification-metrics {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 145px;
    height: 130px;
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
    box-sizing: border-box;
  }

  .antenna-verification-metric {
    box-sizing: border-box;
    padding: 20px 24px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-top: 5px solid #D49A32;
  }

  .antenna-verification-metric-label {
    margin-bottom: 7px;
    font-size: 14px;
    color: #66777E;
  }

  .antenna-verification-metric-value {
    font-size: 39px;
    line-height: 1.1;
    font-weight: 800;
    color: #D49A32;
  }

  .antenna-verification-metric-note {
    margin-top: 5px;
    font-size: 12px;
    color: #52646A;
  }

  /* Detailed findings */

    .antenna-verification-details {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 300px;
    height: 205px;
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
    box-sizing: border-box;
  }

  .antenna-verification-card {
    box-sizing: border-box;
    padding: 14px 18px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-left: 5px solid #0F9D8A;
    overflow: visible;
  }

  .antenna-verification-card h2 {
    margin: 0 0 9px 0;
    font-size: 19px;
    line-height: 1.25;
    font-weight: 700;
    color: #23496B;
  }

  .antenna-verification-card p {
    margin: 0 0 5px 0;
    font-size: 11px;
    line-height: 1.35;
    color: #52646A;
    overflow-wrap: anywhere;
  }



  .antenna-verification-ratio {
    font-size: 17px;
    font-weight: 800;
    color: #D49A32;
  }

  /* Engineering takeaway */

  .antenna-verification-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 530px;
    min-height: 80px;
    padding: 16px 20px;
    box-sizing: border-box;
    background: #F8F0DF;
    border-left: 5px solid #D49A32;
    font-size: 13px;
    line-height: 1.5;
    color: #44575E;
  }

  .antenna-verification-takeaway strong {
    color: #23496B;
  }

  /* Source note */

  .antenna-verification-source {
    position: absolute;
    left: 78px;
    bottom: 22px;
    font-size: 10px;
    color: #87959A;
  }

  /* SLIDE 26 — IMPLEMENTATION METRICS AND DESIGN-SPACE EXPLORATION */

  section.implementation-dse {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .implementation-dse-title {
    position: absolute;
    left: 75px;
    top: 38px;
    font-size: 35px;
    font-weight: 800;
    color: #23496B;
  }

  .implementation-dse-subtitle {
    position: absolute;
    left: 78px;
    top: 91px;
    font-size: 15px;
    color: #66777E;
  }
  /* Configuration comparison */

  .implementation-dse-table-wrap {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 145px;
    height: 275px;
    box-sizing: border-box;
    overflow: hidden;
  }

  .implementation-dse-table-wrap table {
    position: static;
    display: table;
    width: 100%;
    height: 100%;
    margin: 0;
    border-collapse: collapse;
    table-layout: fixed;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
  }

  .implementation-dse-table-wrap th,
  .implementation-dse-table-wrap td {
    padding: 14px 18px;
    text-align: left;
    vertical-align: middle;
    border: 1px solid #DCE5E1;
    box-sizing: border-box;
  }

  .implementation-dse-table-wrap th {
    background: #23496B;
    color: #FFFFFF;
    font-size: 17px;
    font-weight: 700;
  }

  .implementation-dse-table-wrap td {
    background: #FFFFFF;
    color: #23496B;
    font-size: 18px;
  }

  .implementation-dse-table-wrap th:nth-child(1),
  .implementation-dse-table-wrap td:nth-child(1) {
    width: 30%;
  }

  .implementation-dse-table-wrap th:nth-child(2),
  .implementation-dse-table-wrap td:nth-child(2) {
    width: 30%;
  }

  .implementation-dse-table-wrap th:nth-child(3),
  .implementation-dse-table-wrap td:nth-child(3) {
    width: 40%;
  }

  .implementation-dse-table-wrap tbody tr:nth-child(even) td {
    background: #F4F7F7;
  }

  /* Key observations */

  .implementation-dse-observations {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 435px;
    height: 115px;
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 16px;
    box-sizing: border-box;
  }

  .implementation-dse-card {
    min-width: 0;
    box-sizing: border-box;
    padding: 15px 17px;
    background: #FFFFFF;
    border: 1px solid #DCE5E1;
    border-top: 4px solid #0F9D8A;
    overflow: hidden;
  }

  .implementation-dse-card-label {
    margin-bottom: 7px;
    font-size: 14px;
    font-weight: 700;
    color: #23496B;
  }

  .implementation-dse-card-text {
    margin: 0;
    font-size: 12px;
    line-height: 1.45;
    color: #52646A;
  }

  /* Engineering takeaway */

  .implementation-dse-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 565px;
    min-height: 62px;
    padding: 13px 18px;
    box-sizing: border-box;
    background: #E8F2EF;
    border-left: 5px solid #0F9D8A;
    font-size: 13px;
    line-height: 1.5;
    color: #44575E;
  }

  .implementation-dse-takeaway strong {
    color: #23496B;
  }

  /* Source note */

  .implementation-dse-source {
    position: absolute;
    left: 78px;
    bottom: 22px;
    font-size: 10px;
    color: #87959A;
  }

  /* SLIDE 27 — FINAL IMPLEMENTATION DELIVERABLES */

  section.implementation-deliverables-slide {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .implementation-deliverables-title {
    position: absolute;
    left: 75px;
    top: 42px;
    font-size: 36px;
    font-weight: 800;
    color: #23496B;
  }

  .implementation-deliverables-subtitle {
    position: absolute;
    left: 78px;
    top: 95px;
    font-size: 16px;
    color: #66777E;
  }

  .implementation-deliverables-grid {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 155px;
    display: grid;
    grid-template-columns: 1fr 1fr 1fr;
    gap: 16px;
  }

  .implementation-deliverables-card {
    height: 310px;
    box-sizing: border-box;
    padding: 21px 18px;
    background: #FFFFFF;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.05);
  }

  .implementation-deliverables-card:nth-child(2) {
    border-top-color: #D49A32;
  }

  .implementation-deliverables-card:nth-child(3) {
    border-top-color: #23496B;
  }

  .implementation-deliverables-card h2 {
    margin: 0 0 16px 0;
    font-size: 21px;
    color: #23496B;
  }

  .implementation-deliverables-file {
    margin-bottom: 17px;
    padding: 10px 8px;
    background: #EAF2F0;
    color: #087F72;
    font-size: 14px;
    font-weight: 700;
    overflow-wrap: anywhere;
  }

  .implementation-deliverables-card:nth-child(2) .implementation-deliverables-file {
    background: #FBF2DF;
    color: #946717;
  }

  .implementation-deliverables-card:nth-child(3) .implementation-deliverables-file {
    background: #E8EEF4;
    color: #23496B;
  }

  .implementation-deliverables-card p {
    margin: 0 0 12px 0;
    font-size: 14px;
    line-height: 1.45;
    color: #53656C;
  }

  .implementation-deliverables-card strong {
    color: #34474F;
  }

  .implementation-deliverables-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 495px;
    padding: 19px 22px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 15px;
    line-height: 1.45;
    color: #44575E;
  }

  .implementation-deliverables-takeaway strong {
    color: #087F72;
  }

  .implementation-deliverables-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

    /* SLIDE 28 — CONCLUSION AND FUTURE WORK */

  section.conclusion-future-work {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .conclusion-title {
    position: absolute;
    left: 75px;
    top: 42px;
    font-size: 36px;
    font-weight: 800;
    color: #23496B;
  }

  .conclusion-subtitle {
    position: absolute;
    left: 78px;
    top: 95px;
    font-size: 16px;
    color: #66777E;
  }

  .conclusion-grid {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 155px;
    display: grid;
    grid-template-columns: 1fr 1fr 1fr;
    gap: 16px;
  }

  .conclusion-card {
    height: 310px;
    box-sizing: border-box;
    padding: 21px 18px;
    background: #FFFFFF;
    border-top: 5px solid #0F9D8A;
    box-shadow: 0 4px 14px rgba(30, 50, 60, 0.05);
  }

  .conclusion-card:nth-child(2) {
    border-top-color: #D49A32;
  }

  .conclusion-card:nth-child(3) {
    border-top-color: #23496B;
  }

  .conclusion-card h2 {
    margin: 0 0 16px 0;
    font-size: 21px;
    color: #23496B;
  }

  .conclusion-highlight {
    margin-bottom: 17px;
    padding: 10px 8px;
    text-align: center;
    background: #EAF2F0;
    color: #087F72;
    font-size: 15px;
    font-weight: 700;
  }

  .conclusion-card:nth-child(2) .conclusion-highlight {
    background: #FBF2DF;
    color: #946717;
  }

  .conclusion-card:nth-child(3) .conclusion-highlight {
    background: #E8EEF4;
    color: #23496B;
  }

  .conclusion-card p {
    margin: 0 0 12px 0;
    font-size: 14px;
    line-height: 1.45;
    color: #53656C;
  }

  .conclusion-card strong {
    color: #34474F;
  }

  .conclusion-takeaway {
    position: absolute;
    left: 78px;
    right: 78px;
    top: 495px;
    padding: 19px 22px;
    box-sizing: border-box;
    background: #EAF2F0;
    border-left: 5px solid #0F9D8A;
    font-size: 15px;
    line-height: 1.45;
    color: #44575E;
  }

  .conclusion-takeaway strong {
    color: #087F72;
  }

  .conclusion-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }

    /* FINAL SLIDE — THANK YOU */

  section.thank-you-slide {
    background: #F7F8F6;
    color: #172A32;
    font-family: Arial, sans-serif;
    padding: 0;
    position: relative;
    overflow: hidden;
  }

  .thank-you-accent {
    position: absolute;
    left: 78px;
    top: 185px;
    width: 7px;
    height: 190px;
    background: #0F9D8A;
  }

  .thank-you-title {
    position: absolute;
    left: 110px;
    top: 205px;
    font-size: 64px;
    font-weight: 800;
    color: #23496B;
    margin: 0;
  }

  .thank-you-subtitle {
    position: absolute;
    left: 114px;
    top: 295px;
    font-size: 22px;
    color: #66777E;
  }

  .thank-you-divider {
    position: absolute;
    left: 114px;
    top: 355px;
    width: 110px;
    height: 4px;
    background: #D49A32;
  }

  .thank-you-project {
    position: absolute;
    left: 114px;
    top: 385px;
    font-size: 18px;
    font-weight: 700;
    color: #23496B;
  }

  .thank-you-details {
    position: absolute;
    left: 114px;
    top: 420px;
    font-size: 14px;
    color: #66777E;
  }

  .thank-you-footer {
    position: absolute;
    left: 78px;
    right: 78px;
    bottom: 22px;
    border-top: 1px solid #D8E1DF;
    padding-top: 8px;
    font-size: 10px;
    color: #87959A;
  }
---

<!-- SLIDE 1 — COVER -->

<!-- _class: cover -->

<div class="cover-project">
ASIC DESIGN PROJECT
</div>

<div class="cover-title">
FIFO DMA<br>
<span>CONTROLLER</span>
</div>

<div class="cover-subtitle">
RTL Design, Functional Verification<br>
and Physical Implementation using SKY130HD
</div>

<div class="cover-line"></div>

<div class="cover-side">
RTL DESIGN • PHYSICAL IMPLEMENTATION
</div>

<div class="cover-details">

<div class="cover-detail">
<div class="cover-label">PROJECT</div>
<div class="cover-value">
FIFO-Based Direct Memory Access Controller
</div>
</div>

<div class="cover-detail">
<div class="cover-label">SUBMITTED BY</div>
<div class="cover-value">
<span class="cover-name">SOUMYADEEP DUTTA</span><br>
<span class="cover-reg">24BVD1002</span>
</div>
</div>

<div class="cover-detail">
<div class="cover-label">IMPLEMENTATION</div>
<div class="cover-value">
Verilog HDL<br>
SKY130HD · OpenROAD
</div>
</div>

</div>


---

<!-- SLIDE 2 — PROJECT OVERVIEW -->
<!-- _class: overview -->

<div class="overview-title">
Project Overview
</div>

<div class="overview-subtitle">
Design objective, motivation and implementation scope
</div>

<div class="overview-grid">

<div class="overview-card">
<h2>01 · The Problem</h2>
<p>
Repeated data transfers require control and address-management overhead. The project explores more efficient memory transfers using DMA.
</p>
</div>

<div class="overview-card">
<h2>02 · The Approach</h2>
<p>
Develop and compare Basic DMA, Burst DMA and FIFO-based DMA implementations using Verilog RTL and simulation.
</p>
</div>

<div class="overview-card">
<h2>03 · Performance</h2>
<p>
Measure transfer latency and throughput for 8-word and 32-word transfers using the available simulation reports.
</p>
</div>

<div class="overview-card">
<h2>04 · ASIC Implementation</h2>
<p>
Synthesize the FIFO DMA design and carry it through placement, routing and GDSII generation using SKY130HD and OpenROAD.
</p>
</div>

</div>

<div class="overview-banner">
<strong>PROJECT GOAL</strong><br>
Evaluate the performance benefit of FIFO-based DMA and demonstrate its progression from RTL to physical layout.
</div>

<div class="overview-footer">
FIFO DMA Controller · Final Project Review
</div>

---

<!-- SLIDE 3 — SYSTEM ARCHITECTURE -->
<!-- _class: architecture -->

<div class="architecture-title">
System Architecture
</div>

<div class="architecture-subtitle">
Three RTL approaches for memory-to-memory data transfer
</div>

<div class="architecture-panel">
<h2>Common Interface</h2>
<p>
Start request · Source address · Destination address · Transfer count · Read data · Write data · Busy and done status
</p>
</div>

<div class="architecture-branches">

<div class="architecture-card">
<h2>Basic DMA</h2>
<p>
Control FSM sequences individual read and write operations.</p>
<p>
A data register temporarily holds each word before it is written to the destination.
</p>
<div class="architecture-tag">IDLE → READ → WRITE</div>
</div>

<div class="architecture-card">
<h2>Burst DMA</h2>
<p>
A four-word burst buffer collects data before the controller drains it to the destination.</p>
<p>
Separate fill and drain phases manage each burst.
</p>
<div class="architecture-tag">FILL → DRAIN</div>
</div>

<div class="architecture-card">
<h2>FIFO DMA</h2>
<p>
Four explicit storage registers form the FIFO, controlled by read/write pointers and an occupancy counter.</p>
<p>
Push and pop conditions manage buffered transfers.
</p>
<div class="architecture-tag">4-ENTRY FIFO</div>
</div>

</div>

<div class="architecture-footer">
FIFO DMA Controller · Final Project Review
</div>

---

<!-- SLIDE 4 — RTL IMPLEMENTATION -->
<!-- _class: rtl-implementation -->

<div class="rtl-implementation-title">
RTL Implementation
</div>

<div class="rtl-implementation-subtitle">
How the three controllers manage data transfers
</div>

<div class="rtl-implementation-grid">

<div class="rtl-implementation-card">
<h2>Basic DMA</h2>
<div class="rtl-state">IDLE → READ → WRITE</div>
<p>
<strong>Storage:</strong> Single data register.
</p>
<p>
<strong>Operation:</strong> Reads one word, holds the data, then performs the write operation.
</p>
<p>
<strong>Control:</strong> FSM sequences individual transfers.
</p>
</div>

<div class="rtl-implementation-card">
<h2>Burst DMA</h2>
<div class="rtl-state">FILL → DRAIN</div>
<p>
<strong>Storage:</strong> Four-word burst buffer.
</p>
<p>
<strong>Operation:</strong> Collects a burst of words before draining the buffer.
</p>
<p>
<strong>Control:</strong> Separate fill and drain phases.
</p>
</div>

<div class="rtl-implementation-card">
<h2>FIFO DMA</h2>
<div class="rtl-state">PUSH ↔ POP</div>
<p>
<strong>Storage:</strong> Four-entry FIFO.
</p>
<p>
<strong>Operation:</strong> Tracks buffered data using read/write pointers and an occupancy counter.
</p>
<p>
<strong>Control:</strong> Push and pop conditions manage data movement.
</p>
</div>

</div>

<div class="rtl-implementation-takeaway">
<strong>Key distinction:</strong> Basic DMA transfers one word at a time; Burst DMA groups transfers in a four-word buffer; FIFO DMA uses queue-based buffering to manage data flow.
</div>

<div class="rtl-implementation-footer">
FIFO DMA Controller · Final Project Review
</div>

---

<!-- SLIDE 5 — SIMULATION SETUP -->
<!-- _class: simulation-setup -->

<div class="simulation-title">
Simulation Setup and Test Scenarios
</div>

<div class="simulation-subtitle">
A common transfer workload for comparing the three RTL implementations
</div>

<div class="simulation-grid">

<div class="simulation-card">
<h2>01 · RTL Designs</h2>
<p>
Basic DMA, Burst DMA and FIFO DMA are implemented as separate Verilog modules, each with its own testbench.
</p>
</div>

<div class="simulation-card">
<h2>02 · Transfer Workload</h2>
<p>
The uploaded testbenches configure a 32-word transfer. This provides a common workload for the initial comparison.
</p>
</div>

<div class="simulation-card">
<h2>03 · Functional Checks</h2>
<p>
Use the simulation waveforms and completion signals to inspect transfer sequencing and controller behaviour.
</p>
</div>

<div class="simulation-card">
<h2>04 · Performance Metrics</h2>
<p>
Compare transfer cycles, elapsed time and throughput using the recorded simulation results.
</p>
</div>

</div>

<div class="simulation-banner">
<strong>Test condition:</strong> The currently uploaded testbenches specify 32-word transfers. Include 8-word results only when the corresponding simulation evidence is available.
</div>

<div class="simulation-footer">
FIFO DMA Controller · Final Project Review
</div>

---

<!-- SLIDE 6 — BASIC DMA WAVEFORM -->
<!-- _class: basic-waveform -->

<div class="basic-waveform-title">
Basic DMA — Simulation Waveform
</div>

<div class="basic-waveform-subtitle">
Individual read and write operations controlled by the FSM
</div>

<div class="basic-waveform-image">
<img src="basic_dma_waveform.png" alt="Basic DMA simulation waveform">
</div>

<div class="basic-waveform-caption">
<strong>What to observe:</strong> The controller progresses through IDLE, READ and WRITE states while transferring data one word at a time. Use the waveform to point out the read/write control signals and transfer completion.
</div>

<div class="basic-waveform-footer">
FIFO DMA Controller · Simulation Results
</div>

---

<!-- SLIDE 7 — BURST DMA WAVEFORM -->
<!-- _class: burst-waveform -->

<div class="burst-waveform-title">
Burst DMA — Simulation Waveform
</div>

<div class="burst-waveform-subtitle">
Four-word buffering with separate fill and drain phases
</div>

<div class="burst-waveform-image">
<img src="burst_dma_waveform.png" alt="Burst DMA simulation waveform">
</div>

<div class="burst-waveform-caption">
<strong>What to observe:</strong> Identify the buffer fill and drain phases, the read/write control activity and the completion signal. The waveform should demonstrate the behaviour of your four-word burst buffer.
</div>

<div class="burst-waveform-footer">
FIFO DMA Controller · Simulation Results
</div>

---

<!-- SLIDE 8 — FIFO DMA WAVEFORM -->
<!-- _class: fifo-waveform -->

<div class="fifo-waveform-title">
FIFO DMA — Simulation Waveform
</div>

<div class="fifo-waveform-subtitle">
Four-entry FIFO with read/write pointer and occupancy tracking
</div>

<div class="fifo-waveform-image">
<img src="fifo_dma_waveform.png" alt="FIFO DMA simulation waveform">
</div>

<div class="fifo-waveform-caption">
<strong>What to observe:</strong> Examine FIFO push/pop activity, occupancy changes, read/write control signals and transfer completion. Check whether simultaneous push and pop operations occur in the displayed interval.
</div>

<div class="fifo-waveform-footer">
FIFO DMA Controller · Simulation Results
</div>

---

<!-- SLIDE 9 — PERFORMANCE COMPARISON -->
<!-- _class: performance-comparison -->

<div class="performance-title">
Performance Comparison
</div>

<div class="performance-subtitle">
Reported results for a 32-word transfer
</div>

<table class="performance-table">
<thead>
<tr>
<th>DMA Design</th>
<th>Transfer Cycles</th>
<th>Throughput (words/cycle)</th>
</tr>
</thead>
<tbody>
<tr>
<td>Basic DMA</td>
<td>65</td>
<td>0.492</td>
</tr>
<tr>
<td>Burst DMA</td>
<td>64</td>
<td>0.500</td>
</tr>
<tr>
<td>FIFO DMA</td>
<td>33</td>
<td>0.970</td>
</tr>
</tbody>
</table>

<div class="performance-highlight">
<strong>Key result:</strong> FIFO DMA completes the reported 32-word transfer in 33 cycles — approximately 49.2% fewer cycles than Basic DMA and 48.4% fewer than Burst DMA.
</div>

<div class="performance-caveat">
Throughput is calculated as 32 words divided by the reported transfer-cycle count. Confirm the cycle counts against the final simulation logs before presenting.
</div>

<div class="performance-footer">
FIFO DMA Controller · Performance Evaluation
</div>

---

<!-- SLIDE 10 — 32-WORD SIMULATION EVIDENCE -->
<!-- _class: performance-evidence-32 -->

<div class="evidence32-title">
32-Word Transfer — Simulation Evidence
</div>

<div class="evidence32-subtitle">
Performance reports from the three DMA implementations
</div>

<div class="evidence32-grid">

<div class="evidence32-card">
<h2>Basic DMA</h2>
<div class="evidence32-image">
<img src="basic_dma_32bit_performance(1).png"
     alt="Basic DMA 32-word performance report">
</div>
</div>

<div class="evidence32-card">
<h2>Burst DMA</h2>
<div class="evidence32-image">
<img src="burst_dma_32bit_performance(1).png"
     alt="Burst DMA 32-word performance report">
</div>
</div>

<div class="evidence32-card">
<h2>FIFO DMA</h2>
<div class="evidence32-image">
<img src="fifo_dma_32bit_performance(1).png"
     alt="FIFO DMA 32-word performance report">
</div>
</div>

</div>

<div class="evidence32-takeaway">
<strong>Observed transfer cycles:</strong> Basic DMA — 65 · Burst DMA — 64 · FIFO DMA — 33
</div>

<div class="evidence32-footer">
FIFO DMA Controller · Simulation Evidence
</div>

---

<!-- SLIDE 11 — 8-WORD PERFORMANCE -->
<!-- _class: performance-8 -->

<div class="performance-8-title">
Performance Comparison
</div>

<div class="performance-8-subtitle">
Reported results for an 8-word transfer
</div>

<div class="performance-8-grid">

<div class="performance-8-card">
<h2>Basic DMA</h2>
<div class="performance-8-metric">Transfer cycles</div>
<div class="performance-8-value">17</div>
<div class="performance-8-throughput">0.471 words/cycle</div>
</div>

<div class="performance-8-card">
<h2>Burst DMA</h2>
<div class="performance-8-metric">Transfer cycles</div>
<div class="performance-8-value">16</div>
<div class="performance-8-throughput">0.500 words/cycle</div>
</div>

<div class="performance-8-card">
<h2>FIFO DMA</h2>
<div class="performance-8-metric">Transfer cycles</div>
<div class="performance-8-value">9</div>
<div class="performance-8-throughput">0.889 words/cycle</div>
</div>

</div>

<div class="performance-8-result">
<strong>Key result:</strong> FIFO DMA completes the reported 8-word transfer in 9 cycles, compared with 17 cycles for Basic DMA and 16 cycles for Burst DMA.
</div>

<div class="performance-8-note">
Source: Uploaded simulation performance reports. Burst DMA reports 165 ns alongside 16 cycles at a 10 ns clock period; verify this discrepancy before presenting elapsed-time comparisons.
</div>

<div class="performance-8-footer">
FIFO DMA Controller · Performance Evaluation
</div>

---

<!-- SLIDE 12 — 8-WORD SIMULATION EVIDENCE -->
<!-- _class: performance-evidence-8 -->

<div class="evidence8-title">
8-Word Transfer — Simulation Evidence
</div>

<div class="evidence8-subtitle">
Performance reports from the three DMA implementations
</div>

<div class="evidence8-grid">

<div class="evidence8-card">
<h2>Basic DMA</h2>
<div class="evidence8-image">
<img src="basic_dma_performance.png"
     alt="Basic DMA 8-word performance report">
</div>
</div>

<div class="evidence8-card">
<h2>Burst DMA</h2>
<div class="evidence8-image">
<img src="burst_dma_performance.png"
     alt="Burst DMA 8-word performance report">
</div>
</div>

<div class="evidence8-card">
<h2>FIFO DMA</h2>
<div class="evidence8-image">
<img src="fifo_performance.png"
     alt="FIFO DMA 8-word performance report">
</div>
</div>

</div>

<div class="evidence8-takeaway">
<strong>Reported transfer cycles:</strong> Basic DMA — 17 · Burst DMA — 16 · FIFO DMA — 9
</div>

<div class="evidence8-footer">
FIFO DMA Controller · Simulation Evidence
</div>

---


<!-- Slide 13 -->
<!-- _class: synthesis -->

<div class="synthesis-title">Synthesis Results</div>
<div class="synthesis-subtitle">Mapped standard-cell netlist · SKY130 HD</div>

<div class="synthesis-grid">
  <div class="synthesis-card">
    <div class="synthesis-number">711</div>
    <div class="synthesis-label">Mapped standard-cell instances</div>
  </div>
  <div class="synthesis-card">
    <div class="synthesis-number">35</div>
    <div class="synthesis-label">Unique standard-cell types</div>
  </div>
  <div class="synthesis-card">
    <div class="synthesis-number">167</div>
    <div class="synthesis-label">D flip-flop instances (dfrtp_1)</div>
  </div>
  <div class="synthesis-card">
    <div class="synthesis-number">129</div>
    <div class="synthesis-label">2:1 multiplexer instances (mux2_1)</div>
  </div>
</div>

<div class="synthesis-takeaway">
  <strong>Synthesis outcome:</strong> The mapped netlist contains sequential and combinational logic for DMA control, buffering, and data-path selection.
</div>

<div class="synthesis-footer">FIFO-Based DMA Controller · Physical Design</div>

---


<!-- Slide 14 -->
<!-- _class: floorplan -->

<div class="floorplan-title">Floorplanning & Pin Placement</div>
<div class="floorplan-subtitle">Physical design setup · FIFO DMA controller</div>

<div class="floorplan-panel">
  <img src="floorplan.png" alt="Floorplan and pin placement">
</div>

<div class="floorplan-stats">
  <div class="floorplan-stat">
    <div class="floorplan-number">150 × 150 µm</div>
    <div class="floorplan-label">Die dimensions from final DEF</div>
  </div>
  <div class="floorplan-stat">
    <div class="floorplan-number">113</div>
    <div class="floorplan-label">Pins defined in final DEF</div>
  </div>
  <div class="floorplan-stat">
    <div class="floorplan-number">933</div>
    <div class="floorplan-label">Components in final DEF</div>
  </div>
</div>

<div class="floorplan-takeaway">
  <strong>Implementation:</strong> The final DEF records the die boundary, I/O pins, and placed components for the physical design.
</div>

<div class="floorplan-footer">FIFO-Based DMA Controller · Physical Design</div>

---


<!-- Slide 15 -->
<!-- _class: placement-pdn -->

<div class="placement-title">Placement, Routing & Power Network</div>
<div class="placement-subtitle">Physical implementation · SKY130 HD</div>

<div class="placement-image-panel">
  <img src="floorplan.png" alt="Routed physical layout of the FIFO DMA controller">
</div>

<div class="placement-stats">
  <div class="placement-stat">
    <div class="placement-number">933</div>
    <div class="placement-label">Components in the final DEF</div>
  </div>
  <div class="placement-stat">
    <div class="placement-number">770</div>
    <div class="placement-label">Signal nets in the final DEF</div>
  </div>
  <div class="placement-stat">
    <div class="placement-number">2</div>
    <div class="placement-label">Special nets recorded in the final DEF</div>
  </div>
</div>

<div class="placement-takeaway">
  <strong>Implementation:</strong> The final DEF records placed components, routed nets, and special nets. Dedicated PDN verification is not presented as complete.
</div>

<div class="placement-footer">FIFO-Based DMA Controller · Physical Design</div>

---


<!-- Slide 16 -->
<!-- _class: routing-layout -->

<div class="routing-title">Routing & Final Layout</div>
<div class="routing-subtitle">Final physical implementation · SKY130 HD</div>

<div class="routing-image-panel">
  <img src="floorplan.png" alt="Final routed layout of the FIFO DMA controller">
</div>

<div class="routing-stats">
  <div class="routing-stat">
    <div class="routing-number">150 × 150 µm</div>
    <div class="routing-label">Die dimensions from final DEF</div>
  </div>
  <div class="routing-stat">
    <div class="routing-number">933</div>
    <div class="routing-label">Components in final DEF</div>
  </div>
  <div class="routing-stat">
    <div class="routing-number">770</div>
    <div class="routing-label">Nets in final DEF</div>
  </div>
</div>

<div class="routing-takeaway">
  <strong>Layout output:</strong> The physical-design flow generated final DEF and GDS files. DRC and antenna violations remain to be addressed.
</div>

<div class="routing-footer">FIFO-Based DMA Controller · Physical Design</div>

---


<!-- Slide 17 -->
<!-- _class: timing-analysis -->

<div class="timing-title">Timing Analysis</div>
<div class="timing-subtitle">Preliminary static timing analysis · 10 ns clock</div>

<div class="timing-grid">
  <div class="timing-card">
    <div class="timing-number">+5.80 ns</div>
    <div class="timing-label">Worst reported setup slack</div>
  </div>
  <div class="timing-card">
    <div class="timing-number">+0.43 ns</div>
    <div class="timing-label">Worst reported hold slack</div>
  </div>
  <div class="timing-card">
    <div class="timing-number">0.00 ns</div>
    <div class="timing-label">Setup total negative slack (TNS)</div>
  </div>
  <div class="timing-card">
    <div class="timing-number">100 MHz</div>
    <div class="timing-label">Target clock frequency</div>
  </div>
</div>

<div class="timing-takeaway">
  <strong>Interpretation:</strong> The reports show positive setup and hold slack under the analyzed constraints. Parasitic extraction did not complete, so these results are preliminary and not signoff-quality timing.
</div>

<div class="timing-footer">FIFO-Based DMA Controller · Physical Design</div>

---


<!-- Slide 18 -->
<!-- _class: physical-verification -->

<div class="verification-title">Physical Verification & Limitations</div>
<div class="verification-subtitle">Outstanding issues identified during implementation</div>

<div class="verification-grid">
  <div class="verification-card">
    <div class="verification-number">49</div>
    <div class="verification-label">DRC violations reported across five rule categories</div>
  </div>
  <div class="verification-card">
    <div class="verification-number">2 + 2</div>
    <div class="verification-label">Antenna violations: 2 nets and 2 pins</div>
  </div>
  <div class="verification-card">
    <div class="verification-number">Incomplete</div>
    <div class="verification-label">Parasitic extraction did not complete successfully</div>
  </div>
  <div class="verification-card">
    <div class="verification-number">Future work</div>
    <div class="verification-label">Resolve physical-rule violations and rerun verification</div>
  </div>
</div>

<div class="verification-takeaway">
  <strong>Limitation:</strong> The layout files were generated, but DRC and antenna violations remain in the available reports. Timing results should therefore be treated as preliminary, not signoff results.
</div>

<div class="verification-footer">FIFO-Based DMA Controller · Physical Design</div>

---

<!-- Slide 19 -->
<!-- _class: cell-distribution -->

<div class="cell-distribution-title">Mapped Standard-Cell Distribution</div>
<div class="cell-distribution-subtitle">Technology-mapped logic statistics · SKY130 HD standard-cell library</div>

<div class="cell-distribution-chart">
  <img src="cell_distribution.png" alt="Top 10 standard-cell types and instance counts">
</div>

<div class="cell-distribution-observations">
  <h2>Key Observations</h2>

  <div class="cell-distribution-item">
    <div class="cell-distribution-label">Clock inverter · clkinv_1</div>
    <div class="cell-distribution-count">171 instances</div>
  </div>

  <div class="cell-distribution-item">
    <div class="cell-distribution-label">Flip-flop · dfxtp_1</div>
    <div class="cell-distribution-count">167 instances</div>
  </div>

  <div class="cell-distribution-item">
    <div class="cell-distribution-label">2:1 multiplexer · mux2_1</div>
    <div class="cell-distribution-count">129 instances</div>
  </div>

  <p class="cell-distribution-description">
    The mapped netlist contains substantial sequential logic and multiplexing, alongside combinational control logic.
  </p>
</div>

<div class="cell-distribution-takeaway">
  <strong>Engineering insight:</strong> The large flip-flop and multiplexer counts are consistent with a design containing state, data selection, and control logic. Cell counts alone do not establish critical-path delay or power.
</div>

<div class="cell-distribution-source">
  Source: cell_distribution.csv · Mapped-netlist analysis; not a verified post-route cell inventory.
</div>

<div class="cell-distribution-page-number"></div>

---

<!-- Slide 20 -->
<!-- _class: standard-cell-placement -->

<div class="standard-cell-placement-title">Standard-Cell Placement Analysis</div>
<div class="standard-cell-placement-subtitle">Physical implementation · Placed standard cells within the design boundary</div>

<div class="standard-cell-placement-visual">
  <img src="standard_cell_placement.png" alt="Standard-cell placement view from OpenROAD">
</div>

<div class="standard-cell-placement-panel">
  <h2>Placement Observations</h2>

  <div class="standard-cell-placement-item">
    <div class="standard-cell-placement-label">Cell distribution</div>
    <p class="standard-cell-placement-description">
      Standard cells are distributed across the core, forming rows of logic instances within the design boundary.
    </p>
  </div>

  <div class="standard-cell-placement-item">
    <div class="standard-cell-placement-label">Uneven occupancy</div>
    <p class="standard-cell-placement-description">
      The visible distribution is non-uniform, with areas of denser placement and open spaces between groups of cells.
    </p>
  </div>

  <div class="standard-cell-placement-item">
    <div class="standard-cell-placement-label">Next physical-design stage</div>
    <p class="standard-cell-placement-description">
      Placement establishes cell locations before detailed routing connects the design through metal interconnects.
    </p>
  </div>
</div>

<div class="standard-cell-placement-takeaway">
  <strong>Engineering insight:</strong> Placement determines the physical locations of standard cells and influences wire length, congestion, and timing. The screenshot alone does not establish whether placement is timing-optimal or congestion-free.
</div>

<div class="standard-cell-placement-source">
  Source: OpenROAD GUI · Standard-cell placement view.
</div>

---

<!-- Slide 21 -->
<!-- _class: detailed-routing -->

<div class="detailed-routing-title">Detailed Routing and Metal Interconnects</div>
<div class="detailed-routing-subtitle">Physical implementation · Detailed metal routing in the OpenROAD layout</div>

<div class="detailed-routing-visual">
  <img src="routing_detailed.png" alt="Detailed routing view showing metal interconnects and vias">
</div>

<div class="detailed-routing-panel">
  <h2>Routing Observations</h2>

  <div class="detailed-routing-item">
    <div class="detailed-routing-label">Multi-layer interconnects</div>
    <p class="detailed-routing-description">
      Multiple routing layers carry signals across the placed standard-cell design.
    </p>
  </div>

  <div class="detailed-routing-item">
    <div class="detailed-routing-label">Dense routing regions</div>
    <p class="detailed-routing-description">
      Closely spaced tracks and intersecting routes are visible in several regions of the layout.
    </p>
  </div>

  <div class="detailed-routing-item">
    <div class="detailed-routing-label">Layer transitions</div>
    <p class="detailed-routing-description">
      Vias connect conductors on different metal layers, allowing routes to cross where required.
    </p>
  </div>
</div>

<div class="detailed-routing-takeaway">
  <strong>Engineering insight:</strong> Detailed routing converts the placement into physical interconnects. Route density, wire length, and layer transitions affect parasitics and can influence timing and design-rule compliance.
</div>

<div class="detailed-routing-source">
  Source: OpenROAD GUI · Detailed routing view.
</div>

---

<!-- Slide 23 -->
<!-- _class: drc-analysis -->

<div class="drc-analysis-title">Design Rule Check: Violation Analysis</div>
<div class="drc-analysis-subtitle">Physical verification · Distribution of reported design-rule violations</div>

<div class="drc-analysis-chart">
  <img src="drc_analysis.png" alt="Bar chart showing DRC violation counts by rule category">
</div>

<div class="drc-analysis-panel">
  <h2>DRC Summary</h2>

  <div class="drc-analysis-total-label">Total reported violations</div>
  <div class="drc-analysis-total">49</div>

  <div class="drc-analysis-item">
    <div class="drc-analysis-label">34 · M1 minimum area</div>
    <p class="drc-analysis-description">
      The largest category, representing approximately 69.4% of all reported violations.
    </p>
  </div>

  <div class="drc-analysis-item">
    <div class="drc-analysis-label">9 · M3 minimum area</div>
    <p class="drc-analysis-description">
      The second-largest category, involving minimum-area constraints on Metal 3.
    </p>
  </div>

  <p class="drc-analysis-description">
    The remaining 6 violations involve M1 width, local-interconnect area, and M2 area rules.
  </p>
</div>

<div class="drc-analysis-takeaway">
  <strong>Engineering insight:</strong> Minimum-area violations dominate the reported DRC results. These violations should be investigated by category and location before claiming physical-verification closure.
</div>

<div class="drc-analysis-source">
  Source: drc_analysis.png · DRC summary data; 49 reported violations.
</div>

---

<!-- Slide 24 -->
<!-- _class: drc-breakdown -->

<div class="drc-breakdown-title">DRC Breakdown and Root-Cause Priorities</div>
<div class="drc-breakdown-subtitle">Physical verification · Violation counts grouped by design-rule category</div>

<div class="drc-breakdown-total">
  <div class="drc-breakdown-total-label">Total reported violations</div>
  <div class="drc-breakdown-total-value">49</div>
  <div class="drc-breakdown-total-note">Across five rule categories</div>
</div>

<div class="drc-breakdown-categories">
  <div class="drc-breakdown-card primary">
    <div class="drc-breakdown-card-label">M1 minimum area · m1.6</div>
    <div class="drc-breakdown-card-value">34</div>
    <div class="drc-breakdown-card-note">69.4% of reported violations</div>
  </div>

  <div class="drc-breakdown-card">
    <div class="drc-breakdown-card-label">M3 minimum area · m3.6</div>
    <div class="drc-breakdown-card-value">9</div>
    <div class="drc-breakdown-card-note">Second-largest category</div>
  </div>

  <div class="drc-breakdown-card">
    <div class="drc-breakdown-card-label">M1 minimum width · m1.1</div>
    <div class="drc-breakdown-card-value">3</div>
    <div class="drc-breakdown-card-note">Metal 1 width constraints</div>
  </div>

  <div class="drc-breakdown-card">
    <div class="drc-breakdown-card-label">Local interconnect area · li.6</div>
    <div class="drc-breakdown-card-value">2</div>
    <div class="drc-breakdown-card-note">Local-interconnect area constraints</div>
  </div>

  <div class="drc-breakdown-card">
    <div class="drc-breakdown-card-label">M2 minimum area · m2.6</div>
    <div class="drc-breakdown-card-value">1</div>
    <div class="drc-breakdown-card-note">Lowest-count category</div>
  </div>
</div>

<div class="drc-breakdown-priority">
  <strong>Recommended investigation priority:</strong> Start with M1 minimum-area violations, followed by M3 minimum-area violations. Inspect the individual violation locations and applicable rules before selecting corrective routing or geometry changes. Re-run DRC after any changes to verify the outcome.
</div>

<div class="drc-breakdown-source">
  Source: drc_summary.csv · 49 reported violations across five categories.
</div>

---

<!-- Slide 25 -->
<!-- _class: antenna-verification -->

<div class="antenna-verification-title">Antenna-Rule Verification</div>
<div class="antenna-verification-subtitle">Physical verification · Antenna violations identified in the routed design</div>

<div class="antenna-verification-metrics">
  <div class="antenna-verification-metric">
    <div class="antenna-verification-metric-label">Reported net violations</div>
    <div class="antenna-verification-metric-value">2</div>
    <div class="antenna-verification-metric-note">Affected nets: read_data[7] and read_data[9]</div>
  </div>

  <div class="antenna-verification-metric">
    <div class="antenna-verification-metric-label">Reported pin violations</div>
    <div class="antenna-verification-metric-value">2</div>
    <div class="antenna-verification-metric-note">Both explicitly flagged on Metal 1 side-area ratio</div>
  </div>
</div>

<div class="antenna-verification-details">
  <div class="antenna-verification-card">
    <h2>Identified Violating Pins</h2>
    <p><strong>Net: read_data[7]</strong></p>
    <p>Pin _0621_/A1 · mux2_1</p>
    <p><span class="antenna-verification-ratio">456.58</span> · Required maximum: 400</p>
    <p><strong>Net: read_data[9]</strong></p>
    <p>Pin _0619_/A1 · mux2_1</p>
    <p><span class="antenna-verification-ratio">537.53</span> · Required maximum: 400</p>
  </div>

  <div class="antenna-verification-card">
    <h2>Verification Findings</h2>
    <p><strong>Rule:</strong> Metal 1 (met1) antenna side-area ratio.</p>
    <p>Both identified pins exceed the reported maximum ratio of 400.</p>
    <p>The second pin has the higher ratio, at 537.53, making it the first candidate for investigation.</p>
    <p>These findings do not establish whether a subsequent corrective run cleared the violations.</p>
  </div>
</div>

<div class="antenna-verification-takeaway">
  <strong>Recommended action:</strong> Investigate the two affected nets and their antenna-rule violations. Apply an appropriate corrective measure, then rerun antenna verification and inspect the new report before claiming closure.
</div>

<div class="antenna-verification-source">
  Source: antenna_report.txt · OpenROAD antenna-rule report.
</div>

---

<!-- Slide 26 -->
<!-- _class: implementation-dse -->

<div class="implementation-dse-title">Implementation Metrics and Design-Space Exploration</div>
<div class="implementation-dse-subtitle">Floorplanning · Comparison of three recorded utilization configurations</div>

<div class="implementation-dse-table-wrap">

| Target Utilization | Reported Area (µm²) | HPWL (µm) |
|:--|:--|:--|
| 47% | **7,772** | Not recorded |
| 58% | 8,090 | 10,010.55 |
| 74% | 8,053 | **9,790.09** |

</div>

<div class="implementation-dse-observations">
  <div class="implementation-dse-card">
    <div class="implementation-dse-card-label">Lowest reported area</div>
    <p class="implementation-dse-card-text">
      The 47% configuration records an area of 7,772 µm².
    </p>
  </div>

  <div class="implementation-dse-card">
    <div class="implementation-dse-card-label">Shortest recorded HPWL</div>
    <p class="implementation-dse-card-text">
      The 74% configuration records 9,790.09 µm, lower than the 58% result.
    </p>
  </div>

  <div class="implementation-dse-card">
    <div class="implementation-dse-card-label">Design-space trade-off</div>
    <p class="implementation-dse-card-text">
      Utilization changes affect the reported area and estimated wire length differently.
    </p>
  </div>
</div>

<div class="implementation-dse-takeaway">
  <strong>Engineering insight:</strong> No single configuration can be declared universally best from these metrics alone. Compare area, wire length, timing, and congestion at equivalent implementation stages before selecting a final floorplan.
</div>

<div class="implementation-dse-source">
  Source: dse_floorplan_results.txt · Recorded floorplan-stage results; not final routed metrics.
</div>

---
<!-- _class: implementation-deliverables-slide -->

<div class="implementation-deliverables-title">Final Implementation Deliverables</div>

<div class="implementation-deliverables-subtitle">Physical-design outputs generated for layout inspection and implementation handoff</div>

<div class="implementation-deliverables-grid">

<div class="implementation-deliverables-card">

<h2>DEF Layout</h2>

<div class="implementation-deliverables-file">fifo_final.def</div>

<p><strong>Format:</strong> Design Exchange Format</p>

<p>Records component placement, design pins, nets and physical routing information.</p>

<p><strong>Reported design:</strong> 933 components and 113 pins.</p>

</div>

<div class="implementation-deliverables-card">

<h2>GDSII Layout</h2>

<div class="implementation-deliverables-file">fifo_final.gds</div>

<p><strong>Format:</strong> GDSII</p>

<p>Exports physical layout geometry for visual inspection and downstream layout workflows.</p>

<p>The generated layout was opened in KLayout for inspection.</p>

</div>

<div class="implementation-deliverables-card">

<h2>OpenROAD Database</h2>

<div class="implementation-deliverables-file">fifo_final.odb</div>

<p><strong>Format:</strong> OpenROAD binary database</p>

<p>Preserves the implementation state for reopening the design and continuing physical-design operations.</p>

<p>Complements the DEF and GDSII deliverables.</p>

</div>

</div>

<div class="implementation-deliverables-takeaway">
<strong>Implementation outcome:</strong> DEF, GDSII and ODB files were generated. These outputs document the physical implementation but do not independently establish signoff closure or tapeout readiness.
</div>

<div class="implementation-deliverables-footer">
FIFO DMA Controller · Final Implementation Deliverables
</div>

---

<!-- _class: conclusion-future-work -->

<div class="conclusion-title">Conclusion and Future Work</div>

<div class="conclusion-subtitle">Functional evaluation, physical implementation and opportunities for further optimization</div>

<div class="conclusion-grid">

<div class="conclusion-card">

<h2>Functional Performance</h2>

<div class="conclusion-highlight">49.2% Fewer Cycles</div>

<p>The FIFO-based DMA completed the reported 32-word transfer in 33 cycles, compared with 65 cycles for Basic DMA.</p>

<p><strong>Throughput:</strong> 0.970 words/cycle for FIFO DMA versus 0.492 for Basic DMA.</p>

</div>

<div class="conclusion-card">

<h2>Physical Implementation</h2>

<div class="conclusion-highlight">RTL-to-GDSII Flow</div>

<p>The design progressed through synthesis, floorplanning, placement and routing, with DEF, ODB and GDSII deliverables generated.</p>

<p><strong>Recorded area:</strong> 7,772 µm² at the reported 47% utilization floorplan stage.</p>

</div>

<div class="conclusion-card">

<h2>Future Work</h2>

<div class="conclusion-highlight">Improve PPA Closure</div>

<p>Investigate remaining design-rule and antenna-rule findings, then validate the corrected layout.</p>

<p>Further work includes timing verification, congestion analysis and power estimation using a validated implementation flow.</p>

</div>

</div>

<div class="conclusion-takeaway">
<strong>Conclusion:</strong> The FIFO-based DMA demonstrates improved transfer-cycle efficiency and a completed set of physical implementation outputs. Further verification and optimization are required before claiming signoff readiness.
</div>

<div class="conclusion-footer">
FIFO DMA Controller · Conclusion and Future Work
</div>

---

<!-- _class: thank-you-slide -->

<div class="thank-you-accent"></div>

<div class="thank-you-title">Thank You</div>

<div class="thank-you-subtitle">Questions & Discussion</div>

<div class="thank-you-divider"></div>

<div class="thank-you-project">FIFO-Based DMA Controller</div>

<div class="thank-you-details">
RTL Design · Performance Evaluation · Physical Implementation
</div>

<div class="thank-you-footer">
FIFO DMA Controller · Final Review
</div>