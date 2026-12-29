Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE021606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehU3RpmE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWeo-0000t1-EB; Tue, 29 Dec 2026 07:50:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luob87709@gmail.com>)
 id 1xiSOk-0006sG-Ox
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:17:34 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luob87709@gmail.com>)
 id 1xiSOj-0001Aj-2p
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:17:34 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-387486ad5abso11385284eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 00:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798532251; x=1799137051; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dKlc3AbIKnrofKINQBtvyMChOwZxOihRuNdczLQA5kM=;
 b=ehU3RpmEE1KdMX6rSQAErm1qE3rwCvLOyvBHPblkNQZViMk89SajqKs9rUROp2qYc7
 kpSMTCZouOUOwTNHEH7/PMowBffqfLYYPCVedO3KY5fsSoosfs2w3RjABee4HECrnN50
 0HAt5Ip49lzGCWI28li5N9v45iKwMWk/g5OBP0bX+zLkhlUMTMlWqiJpfj+tCKCTyc8E
 wUosRicHymKvDL+CQVUEFvIey6waiaCGJav2FavXdp/GUwvrFUWjqYGKjudRtaUz1Wp6
 qZQHbUK3E/rmoM2H9kkMqHm37XujC6soWFa1pGQlQ+aQ+i1db8eUQ2U4+yOYsCrvmZ+U
 MTGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798532251; x=1799137051;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dKlc3AbIKnrofKINQBtvyMChOwZxOihRuNdczLQA5kM=;
 b=iXwPicjSfZqGhJGW4gYVvWtCwdizgODFni/F5LLyXC4WApmqiNPsBYmjtwHNNmvpJ9
 uR7yEPX2k+cBGZ5EIioSIrzpo2alSqJZew8Q6audzzB368H9h5eeBc/Bd58udEPnLg36
 R1UhaxKoRpLz6gc0RCKAo7gY9TeTRzOYufHuqVeFve4epGFisLKB39DAfEa4EpD88KTW
 5vEMDKvr/NVLLfhdQz6lMFrvb5Sk/uYLiFvCVzTnf2pmYxH6HMTESFFWotbNmxGtzJ57
 OAdwoP+4/OfFI/10oASmIQnrOgnuAtNoGdyM58jdm/cAacRPiWCjcftO2NuyNvIhhp7R
 QO0w==
X-Gm-Message-State: AB4q+uEUnUKKIGt1EvtflgDH6WqrcUtomRarGBbev8DMeHkDIGfHJPYF
 sMITRR7Tj3K2PxavzxUhvOtkF5qahb26j1qymXFwlBP+ndJ6YWV1NG1OsgxWrN2aAiiMBA==
X-Gm-Gg: AZFdTZcrT5XBoGySQZcEGsOf9mVNbdlcUXkHcwusZNlZLWj5SPZqUwIfYUdWI5Yt/k8
 j9vZGZKI5t9xKaOYIuwfUBhRh+6jPfh4m7u44v9QIb5wTM+0ZtDLapZenhx1d1zreMUWPyaXzRL
 EW8BwTmS7X3Yi0hZmd16o7DV9FRzYy0CFKF/ekTDDWC39gSJU2PvBWKPQGliHI3ZKlmbZnnychQ
 Gh+xiHHe/CJcB+QJd4icjMgB7JkkspeznDwfZ3NDXtTSpm8vo+CIETMkhuD9rZqxUkkCeXNa6UO
 Rmmt2pHCOYI9/HcpRvQES4rAb2l0BrXc/zcgxzpEfXsLMmYqPzkrusvoAFjGha5LEXwyDSHrFUt
 N5Q1rCe9+i59+8T+ttCGNDrzqdJKBJffxjK9kPiSQEk/ZQm7vJtnDfcg/YVWhPjTvLh1IEVgQEZ
 6wxrm0f7WqVcUzvhMJRfbfNGHR86oKE55+Mn08DKGRV8nRnrNIoj9No7opgfSicVR+F4bekcPdo
 gPMtCxilVZMWk6IaLI5QUfo9E30FTlZwfMgLd94e2B+xvYc7FWrDYa59bYoPu229yTjVS94S+Fm
 sI7dpk6+SOn2oiKhSyUbITyzo4QgXfLbPsepVcRKNT2IQfmm7dW9nyRrxPgnUVq86RCDLgLkymF
 oFA96bsaGyySnFat+kcC6sCSlakEifek2XMcL5/dkO7IuxJ/6ZAkOwiiKJy9qtOZhyyG0JFOjIm
 6NJgvBL9osS3vex4VpUzJPGR1CFpIhksW93N3oGG4ZNLZjFMQLljWww50/0kRI5J1oBho4KgeHn
 /Mh66QifAasYiVVoUf7iosBl5m93HA=
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id
 5a478bee46e88-38b180cde8fmr33463308eec.4.1798532250766; 
 Tue, 29 Dec 2026 00:17:30 -0800 (PST)
Received: from desktop-ukjw9at.dns
 (ec2-52-220-177-19.ap-southeast-1.compute.amazonaws.com. [52.220.177.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3eff0d06sm28703528eec.17.2026.12.29.00.17.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:17:30 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
 Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>,
 Jason Wang <jasowangio@gmail.com>, David Hildenbrand <david@kernel.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bin Luo <luob87709@gmail.com>
Subject: [PATCH 0/5] hw/virtio: bind BHs, NIC,
 and timers to transport reentrancy guard
Date: Tue, 29 Dec 2026 16:17:16 +0800
Message-ID: <20261229081721.457-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=luob87709@gmail.com; helo=mail-dy1-x132f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 29 Dec 2026 07:50:15 -0500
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

Commit df12999cc8 ("hw/net/virtio-net: Protect from DMA re-entrancy bugs")
switched virtio-net's tx_bh to virtio_bh_new_guarded() so it engages the
virtio transport's mem_reentrancy_guard rather than the child virtio
device's guard, and commit 8b425d56c8 ("util/qemu-timer: Add optional
reentrancy guard to the timer API") added guarded timers.

Several remaining virtio BHs, NIC callbacks, and timers still either bind
to the wrong DeviceState layer (child device instead of transport) or use
unguarded timers:
- virtio-serial-bus: port->bh passes VirtIOSerialPort to
  virtio_bh_new_guarded(), resolving VirtIOSerial instead of the transport.
- virtio-net: qemu_new_nic() passes &dev->mem_reentrancy_guard; tx_timer
  and RSC drain_timer are unguarded.
- virtio-balloon: free_page_bh passes &dev->mem_reentrancy_guard;
  stats_timer is unguarded.
- virtio-iommu / virtio-rng: cmd_timer and rate_limit_timer are unguarded.

This series adds timer_new_ms_guarded() and virtio_get_reentrancy_guard(),
and updates the above devices to bind consistently to the transport's
mem_reentrancy_guard.

Bin Luo (5):
  hw/virtio: add virtio_get_reentrancy_guard() and
    timer_new_ms_guarded()
  hw/char/virtio-serial-bus: bind port BH to transport reentrancy guard
  hw/net/virtio-net: bind NIC and timers to transport reentrancy guard
  hw/virtio/virtio-balloon: bind free_page_bh and stats_timer to
    transport guard
  hw/virtio: guard virtio-iommu and virtio-rng timers

 hw/char/virtio-serial-bus.c |  3 ++-
 hw/net/virtio-net.c         | 15 ++++++++-------
 hw/virtio/virtio-balloon.c  | 33 +++++++++++++++++++++++++--------
 hw/virtio/virtio-iommu.c    |  5 +++--
 hw/virtio/virtio-rng.c      |  5 +++--
 hw/virtio/virtio.c          | 15 +++++++++------
 include/hw/virtio/virtio.h  |  2 ++
 include/qemu/timer.h        | 24 ++++++++++++++++++++++++
 8 files changed, 76 insertions(+), 26 deletions(-)

-- 
2.43.0


