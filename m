Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56927606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZF6r1flh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xixhV-0002su-2t; Wed, 30 Dec 2026 12:43:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <makovick@gmail.com>)
 id 1xixhF-0002qX-S6
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:42:53 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <makovick@gmail.com>)
 id 1xixhE-0006Sl-2C
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:42:45 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so58163335e9.1
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 09:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798652562; x=1799257362; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=G+zZ0gZDX8McVEBA3DIpCmvU/PgnQj9MdePFgy9375s=;
 b=ZF6r1flhOitwtgDd0peQClqUnuCnrjm5gHPNpTTQiAP4wQZCa9npJM17jGlVTmzBup
 kxTj/dla9UU2sT7bGzRc8Eo66RqGd8Pi0g//dESbljqgpbM0fHrVGd4WYkraJ/cRlkgA
 ECaRXVqw/ac9j1R/zheWUYWpIvmCsQTChjZlanOSn1fZcO4iCbc9nTp2YGnrTU1CKRrm
 djR8BFYJotsfPjb8gAjZXPuBRPiYiyJ8kunyu5XEgbTabFsWDv584e0dTAfKB7S7xIvz
 oLsjqccRmSMCT7K77lUBJeMl9siJ8zrRB6Nc40Xg/eExTMhFxS+x0Vel9OzrspskSPeG
 Whrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798652562; x=1799257362;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=G+zZ0gZDX8McVEBA3DIpCmvU/PgnQj9MdePFgy9375s=;
 b=bmtXq235bj1O+LHKUvrrTn4l7pqjBHQf/rUudDqu8RX+OefwI9mkGMD8AJF7FSFXll
 9pUBaLsNGIAi8YKo6T49W1qD2RQDNaSR6YBS28F392mQ0cRBPwxnMtwfbxGGjtKnoznA
 7B9TQX7KF0CVDybG4xFoLrdqqhkUkRoxxYuD0uWzdDoOXaEIIoxRy8fKjnR0ChhJ3p2c
 ghOfOMwwTB6WeGJ+CPNzilqgEhQuTHlwD1wtftc3i70fi2dthTdVQlIjY2zTqpVpBrkg
 wQbej81jXFgRrxUzZZxqX20fITSOJyVUP1PVmhs2DKTWdhoabolnBYNp/hZwt/rTw2c+
 YBiw==
X-Gm-Message-State: AB4q+uHXkwcqQMTUff5pdHpq/eWWj6Cy2ku73v/CCquhZDtTSGu/aX1u
 ncSxhniLOeeF6fACk9Xgf6kE5xq2Di29Y7G1JM0moMMYixx4ADX2KXr2
X-Gm-Gg: AZFdTZdpuZ0tQj1F/TBGNNh5/lsneLik4aBu2hbu7vzz0RetR5yom0HZF+dAWpblvhX
 npB+KKHLvZ30Vd4TKV237qtgEM44xIw3/0LULCz1snOIyUG5l6wqnNKEjqdbDmG7AgNdph3IXuG
 KG0Gydf7X5avgtfMuqefon7OY5A8vPGQkr5uJgTPQn3FVbDG40Psfk1J2Fw0CD6KgQW1hveHPsM
 rWiPIDka9mnlqOpz5iiodR2WF/J3SSe19AqfSeP0MtdGihijNSXQB9rK5KWqX1qaaQ46aAnTnti
 m4GIinc/uV9SZIUAWgDgFtRGlDg12SVwuzMFlVeDMa+oCBWKkeu4AvWdJsdJEAIk536clVjrRUy
 KSeutrb2vj9Vp7OCESEwuAHJHyp6LKhlIF+0S1jjrDPgdtMIJlQLdFihFxE01T/EAGqZ5P1JlIU
 nm1Rx0VRPyS5E0A/fL1hNnLrQCsWU69KFnrfxmMhJ9MNvFIM1Ydtldhxrqf0TuCJr4Zzvi6KAtI
 aGdO1mLw8g74Djzf29EetVsfxAsCEGTd6fep5UiKDNn8lYTBdrodXZ0KxuAhqNRbM2jTW8ZSCgm
 obCFcKDMijRIgHU/MJTzag6Mi7To8IpuLMCGsFfXKmj+iYE0yOj3D8Q=
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id
 5b1f17b1804b1-4bdcf8c1cf5mr439310895e9.17.1798652561637; 
 Wed, 30 Dec 2026 09:42:41 -0800 (PST)
Received: from [192.168.0.10] ([2a03:ab00:1000:1b60:331a:b316:78f6:effc])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm584502055e9.2.2026.12.30.09.42.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 09:42:41 -0800 (PST)
From: Jindrich Makovicka <makovick@gmail.com>
Subject: [PATCH v2 0/2] ui/gtk: Disappearing cursor fixes
Date: Wed, 30 Dec 2026 18:42:36 +0100
Message-Id: <20261230-gtk-wrap-drawing-area-v2-0-96ecc5defad4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNSw6CQBAFr0J6bRtmVBRX3sOwaJlmaJVPehA0h
 LsLeACXldSrN0JgFQ5wjkZQ7iVIU89gNxHkJdWeUdzMYGObGLuL0XcPHJRadEqD1B5JmZBiTui
 0pyJ1FuZtq1zIe+1esx+H1+3OebfEFqOU0DX6WY97s3j/PnqDBjl1xhlyR3MoLr4ieW7zpoJsm
 qYvA/O3aswAAAA=
X-Change-ID: 20261230-gtk-wrap-drawing-area-a0e6a84af9d2
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Jindrich Makovicka <makovick@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=makovick@gmail.com; helo=mail-wm1-x32d.google.com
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These patches fix two bugs causing disappearing mouse cursor with
the GTK UI.

- Invisible cursor over UI elements with -display gtk,gl=on

- Disappearing cursor on guest screen with -device usb-tablet
  and virtio-gpu

Signed-off-by: Jindrich Makovicka <makovick@gmail.com>
---
Changes in v2:
- Add "Avoid clobbering virtio mouse cursor in gd_update_cursor"
- Link to v1: https://lore.kernel.org/qemu-devel/20261230-gtk-wrap-drawing-area-v1-1-e9d1d1ad715f@gmail.com

To: qemu-devel@nongnu.org
Cc: Marc-André Lureau <marcandre.lureau@redhat.com>

---
Jindřich Makovička (2):
      ui/gtk: Wrap drawing area in GdkWindow if needed
      ui/gtk: Avoid clobbering guest mouse cursor in gd_update_cursor

 ui/gtk.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)
---
base-commit: a8576ec53c3204c6335270e7b71270da272bf56a
change-id: 20261230-gtk-wrap-drawing-area-a0e6a84af9d2

Best regards,
--  
Jindrich Makovicka


