Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE26E606A333
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 05:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5yLXbHe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgy6d-0004A6-82; Fri, 25 Dec 2026 00:44:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arisetty@gmail.com>)
 id 1xgy6T-000491-W1
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 00:44:34 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arisetty@gmail.com>)
 id 1xgy6Q-0004MC-Vu
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 00:44:32 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38aa42d64daso5459031eec.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 21:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798177469; x=1798782269; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mbWIA+ho/v8wWK96NKhpYkcyTrAFybvIZBmgbwewjh0=;
 b=a5yLXbHe/WGOh85+OZrhHZpBpUpQmQWEm5DuzF8uW/bvXiiGkEhnhBESpD9ILYVCyJ
 qNZXHDVgG5wWLGNPwx4hlHIfGWXIIRK1qS8ARRnYkRDVYPJbdaqICtpnIvmBQctFu4dN
 vO90joeNPY+9LQlLicPQ6nsypVOtFPNY8qJLfgLdFweTrRHNl3DCArTosTx0xzFdU94K
 GuUf738SgBVZu9sFolMBGUz5NQVWp51x/3Li0Z1+4QF/TE/x8jU3QNv3UJewQGdluC96
 P3v1X1AMeNHCE68f674e+TgM9zLgqvJzMdpb27odmr3CfUqOKQNERYDt5I2iqwbyxPx/
 RU9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798177469; x=1798782269;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mbWIA+ho/v8wWK96NKhpYkcyTrAFybvIZBmgbwewjh0=;
 b=v8vvG47pIAu4wn/a0dnlicApRgHQC18MyerltDkVHyGsRZHOJg0TV/hIkYp8J0CG57
 KOVRUCNICgKFUCUaRVmssW+orzMgpVaKfvoFgBG4sviokDyZbW5RWOaaLSck+GNwY8jk
 ghSwcnupzGuXlWmLPrSgOif2R829H4EloJWPilWPP7B8kPvVKB50nCakHrhGCVqgGIHZ
 h7WMO6dP0OxAL2NF/DnO2vqwQTiluI9g+Ma5DUD8Qk91sJY1KmKUJ4JWSJzfygEocB49
 npnKCR1VZS0R2qV7ft+EBCbtdcjFvfw2ZF9pCKwYjuFTLFUe54f4E5PQea+cNQeT9EKU
 7kAg==
X-Gm-Message-State: AB4q+uHd8R5+V85MEhbOgrdBXcMSvDEKj/TZDk0mPqh0B5xMVT5GXtLn
 zrtaomlnunjFILJb93cPZdoVqcpbaT0A0Q20JeHmVFnTxh7q6jrnu9Z7aLJB3Q==
X-Gm-Gg: AZFdTZenT/PejLIlKI0yM15JdL/dCaw+5T0U6wEc76Kj9oZw5kNY04uAjqDMsqK3yd6
 EV2N5G2Y4ocVY+2xVx0MOUrdgtwsZW9N4gegDxmDPbTW9TWjocwlLTGZr11RA9isjtJp4GbG/yv
 kyyHAwSf1bWA7oIVt2SE3NLrjY4GHY3of0sx07fEXTQfTbjhFXh4P8/7Bscx8bdcJaDg8yG2ua1
 hgB0rUzMnPrl+t0q8f3UkDDbXtYETSJApNmNOOX9ilM5SQmUL3lN5V0rttaxb8UFLcimvXqUNQB
 ewSKSQ9vVJqV1ek6cF/jM62zno5lImeS+HUEddP/ElY+6Wa2vIqe+zVFZFv4O/RqAUrwV201kwR
 MQbADKCRM/DJFZuzghkFR1PrUgoPDcVVM7b6AI5EcAQcMtrZWuZbtCK1PzBb/X+xzNjqEec8CEo
 mDuLnDWWbw5cbJbB+2tCTeCgpNEz/wG+EYyKjBEG27IL4S3nfFDsizcrGhCulrOHDTxnsGruiuy
 JxTppu4QewAKta52Rba6os10oTMg5q89sKVcP2QiBGW5sIYuAm5WTvVSck8Q9YZoGrmwtLUNOS6
 fqWte3JOboYn5YOyhp6gU0Tlh71Yt+Foy3c0ehX7IHZYENqulYOyZL+0ssCitLFbPIbcsv1XUXB
 qQhzgFXokiw/XTQ4=
X-Received: by 2002:a05:7022:b15b:10b0:1b2:42db:8a54 with SMTP id
 a92af1059eb24-1c9b8b325b2mr10066647c88.23.1798177468768; 
 Thu, 24 Dec 2026 21:44:28 -0800 (PST)
Received: from sjc-mpif4.attlocal.net
 ([2600:1700:38c1:3ae0:a032:f7a4:19f9:4da7])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160d18635sm53733663c88.15.2026.12.24.21.44.28
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 24 Dec 2026 21:44:28 -0800 (PST)
From: Chakravarthy Arisetty <arisetty@gmail.com>
X-Google-Original-From: Chakravarthy Arisetty <carisett@akamai.com>
To: qemu-devel@nongnu.org
Cc: stefanb@linux.vnet.ibm.com, armbru@redhat.com, eblake@redhat.com,
 Chakravarthy Arisetty <carisett@akamai.com>
Subject: [PATCH v2 0/2] tpm: Add query-tpm-health QMP command
Date: Thu, 24 Dec 2026 21:44:21 -0800
Message-ID: <20261225054423.7316-1-carisett@akamai.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=arisetty@gmail.com; helo=mail-dy1-x132a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a `query-tpm-health` QMP command and implements it for
the `tpm-emulator` backend so management layers can monitor TPM backend
peer liveness and in-flight command duration on demand.

During testing with a SIGSTOP'd swtpm and an in-flight `tpm2_getrandom`
command in the guest, the QEMU main loop (BQL) blocked inside
`tpm_emulator_unix_tx_bufs()`, preventing regular QMP commands from
executing.  Marking `query-tpm-health` as `'allow-oob': true` and
protecting the tracked state with a dedicated leaf mutex (`health_lock`)
allows it to remain responsive via `exec-oob` during a hang.

Testing performed:
- Idle: `{"exec-oob":"query-tpm-health","id":"h1"}`
  -> `{"return": [{"id": "tpm0", "alive": true}], "id": "h1"}`
- Paused swtpm (`kill -STOP`) with guest blocked in `tpm2_getrandom`:
  -> `{"return": [{"in-flight-ms": 37020, "id": "tpm0", "alive": true}], "id": "h2"}`
- Killed swtpm (`kill -9`):
  -> `{"return": [{"id": "tpm0", "alive": false}], "id": "h3"}`

Changes in v2:
- Replaced the periodic 5-second `PTM_PING` background timer with
  on-demand `kill(pid, 0)` liveness checking and `in-flight-ms` timing.
- Retrieved the swtpm peer PID via `SO_PEERCRED` on the control socket.
- Dropped the `TPM_HEALTH_CHANGED` event for now to keep the series
  minimal and avoid guessing arbitrary timeout thresholds.
- Marked `query-tpm-health` with `'allow-oob': true` so it remains
  callable when a stalled TPM backend blocks the BQL.
- Split the series into two patches: QAPI/generic plumbing (Patch 1)
  and `tpm-emulator` implementation (Patch 2).

Chakravarthy Arisetty (2):
  tpm: Add query-tpm-health QMP command
  tpm-emulator: Track peer liveness and in-flight command duration

 backends/tpm/tpm_backend.c   |  9 +++++
 backends/tpm/tpm_emulator.c  | 65 ++++++++++++++++++++++++++++++++++++
 include/system/tpm_backend.h |  5 +++
 qapi/tpm.json                | 37 ++++++++++++++++++++
 system/tpm.c                 | 16 +++++++++
 5 files changed, 132 insertions(+)

--
2.50.1 (Apple Git-155)


