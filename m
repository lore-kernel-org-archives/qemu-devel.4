Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4BA606A336
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pS8DdGc4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgGtq-000438-RY; Wed, 23 Dec 2026 02:36:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgGtp-00042a-3A
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 02:36:37 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgGtn-00032t-AX
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 02:36:36 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f554371927so11733985ad.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 23:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798011393; x=1798616193; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WzUdZwapPazbGbQW16zQAtdbIugg5DrpV5GNae6EJkM=;
 b=pS8DdGc4SzprhaBSxqs1V4PUwdkFT/m4DyplNnrarKt53t5XgKnSvl4VhYvgP2UPtl
 Um1yf/8bqThOK3C9qUph5dG+ClXOtoYAmBrysUoqFXDaSZ/TH/5Qsme2kWKQCa+8Ncjb
 i+Zg7KYFzJi2xDb87bL/B2jBtVP/aCEZC4rN1w9hVmhpsMoJ9Sjc3VrLVJAWgOZk2EjD
 nnk/C64YlTRJ3zucWvGbdSwW+TGoiu87+VR988a4lliefGFqhsAfMCobv0mLlyUxRX0Y
 J5dUM+YBL1kbarLF5NMMpDvTL4bEit/tT4BvfT0kmlh5of9Ss+Xguqrr28Fq//h/lIcj
 1Tug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798011393; x=1798616193;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WzUdZwapPazbGbQW16zQAtdbIugg5DrpV5GNae6EJkM=;
 b=yUAgfSXZTL1yKqU+f35wDToQ5AvoS4ZR9MNaXlLu9K4b71iB5OA01DFuH/h2WFgIwZ
 yQG7yCvwQNr0VVudeeM3Z/kJRy3Nt6suZTe1HUSkC8nuTXwPacVBN1jGwhuJqF+Q6kXs
 iImqRhgW7cNNCVmlcovwSa07tQuy7GuCYPZEounzs3WrbQVgDjEQK6nH8H1tGVeetlYN
 F4D2Ik8qBxuY3Lbi/8bEOZ16rXPObtEuJfkoDPMKDeC7v82KAO2Jx76tAecJFlzw6Zws
 jwcC7zVeBoMWtIBRB0D4YsYZkvKy9ce5VOU5C6TNhaof6qkw7cEfOu7GFyTqP8oJX2bA
 cYzg==
X-Gm-Message-State: AB4q+uGjmHDJS7+gHqi/gdTmsiM7f1dsz8paGBB3//M97SE4R3gCML4l
 SMHCpHLallnnZkbfqHjYFCRN6ALR7E2Y2LKyJgVAr1Q6J5Kbs1ZZctqJ
X-Gm-Gg: AZFdTZeqtCxMAQm3WF/tO3EXg3GwYhe2nnSTqEKZ452gV13rjxwDWtEIfYBgN1I1p2G
 1R9nAx5d3TKmojwCr0lJodF1aShuFTyth0LsQeddjEDen0wDGROsJ2Ew/AG4dHy5pY/RsBIM7oK
 VZigEAECEnWKQqN5aeAQfbZEW8CesrZkla5Q3k/R+lRNeOhfjUbCDDBhPcqeKbPv2ahuyKKTiM1
 zg7xUAcDpzF2zTU6BcckR341SnIU5Ome8RhLWhP+pjoeUhXPHCQ4pWAI3omSvzKjQ/R61pcfiTX
 xUHFa5nqCoq6XZx6D1BivUe5ec8yRBZ3IzxupAQXBNffM0u8KtKen/GIhLVqxwd6UCrsGp8iYY4
 jCHAd6S7qoP2D1+eZIz5k4RlrHYXLX1XVD2SI6HioWH8M1+rSlhILXJAa/u2p8/L0jxpERRRJzc
 X5Yg8WjFfrrAbPR6JclqcT+SLrHTZkxQgpoGUWgo9inmQ4KMKJHhufb6IOJJLQYEnW9OkEGH6a2
 m02stygwq1WQ12wu22aSvVzEQovtiQn3T7q10NQPAkUG+maQH6ZyvVb+9IADsrZx8qlBd5dQvDN
 CTxDe/v86Px59C2ZXXATpr3uZbok7BZkNPP1rQbZQa3FO0U82jLb1QTQvNOBcT0cJKl3gMHA/7K
 SM6VKATOZ91nr8e91kS+rWHp8k4egwIcz1ygrLlHO2j+6kJAEMt+A
X-Received: by 2002:a17:902:d48d:b0:2f7:1927:6d66 with SMTP id
 d9443c01a7336-2f7659c9ac6mr40842955ad.29.1798011392832; 
 Tue, 22 Dec 2026 23:36:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7882f4b09sm15894525ad.33.2026.12.22.23.36.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 23:36:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/3] hw/virtio: packed virtqueue conformance fixes
Date: Wed, 23 Dec 2026 07:36:22 +0000
Message-Id: <20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQBBE0atIr23ItBpIrhJcOGOpnYWGaRVBv
 LtjXD6KXzsZosLone0UsarpNCa4PKMwNGMP1jaZ5CFPJ1KwL3nVOOvEnW4wRgUfwstJU7SUql/
 Ef0jRp75ti/8izNcNHccJqTpkVHMAAAA=
X-Change-ID: 20261223-b4-virtio-fixes-e5ebcc912a3d
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x634.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series addreses three OASIS VirtIO v1.2 section 2.8 specification
conformance issues in packed virtqueue notification and descriptor
validation:

1/3 Validate VIRTIO_RING_F_EVENT_IDX negotiation and reject invalid/reserved
    event suppression flags in virtio_packed_should_notify().

2/3 Reject combined F_INDIRECT | F_NEXT flags and nested F_INDIRECT
    entries in packed VQs.

3/3 Track the wrap counter across ring wrap and verify descriptor
    availability via is_desc_avail() when traversing direct descriptor
    chains in virtqueue_packed_read_next_desc().

A note: While the linked issue also mentions enforcing indirect table size <=
 vq->vring.num, that check is intentionally omitted here to stay consistent
with virtqueue_split_pop() and avoid breaking existing drivers that use
indirect tables larger than the queue size.

Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (3):
      hw/virtio: validate EVENT_IDX and flags in virtio_packed_should_notify
      hw/virtio: validate indirect descriptor flags in packed VQ
      hw/virtio: check descriptor availability in packed chain traversal

 hw/virtio/virtio.c | 60 +++++++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 57 insertions(+), 3 deletions(-)
---
base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
change-id: 20261223-b4-virtio-fixes-e5ebcc912a3d

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


