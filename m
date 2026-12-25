Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B79606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 08:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjTPDsH3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xh0xd-0001k6-EB; Fri, 25 Dec 2026 03:47:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xh0xa-0001jT-LG
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 03:47:34 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xh0xY-00086Z-Rf
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 03:47:34 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f5a03b2257so24148815ad.2
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 00:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798188451; x=1798793251; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=keWCThRyGDpVziy78V+IBYpjjy2Pu1GL+9tFdUobbcU=;
 b=IjTPDsH3jsmnhsjKt7LoGev2NxqyuIOX3buRLAAldC+bqbp6G5qgjji8WLm11oIAf9
 2S8ZjAXhs++x2YgExOFA5Qi1JHXLnNXOXxn9YD4Dr6nDH0ciZhHEk5O+va4Qoe5gR6jK
 GIu7+0ELkfo/ZKNe30zdOOhhYfHYZcqEgtQMuGYy5aoPM9lRbHpuGmcyLN15UoSBt9tY
 by5QZyaVkJBmaHs5BiLiuFcwlMQPcdr+hM96decGoS6sR3O+ejm3qgetok6p4QQoEdmV
 H911W8lmJaazd3VUgcAaMDVKnDDFXrbL6JNOdtHKulYHLaG5gDnpgI7OulWctNyu5ZYJ
 hd4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798188451; x=1798793251;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=keWCThRyGDpVziy78V+IBYpjjy2Pu1GL+9tFdUobbcU=;
 b=VDEOQkUhG/ajNAksZpuSZCOK5pTho6qfQEeJRSqkS8FhkqL6hpi700RxahP+npPuBA
 8Pmc/98/12D0jyp5OfXPwrJShHavoLXOWhZlpT0c/22mkx+7Y7pdRBzopYQnz8oTxhA3
 HxwYy+8nARxIGffDJrBzLQfIL9dEw6w+8bEw3BtEO9tb7dk9wFLnDT0B65Ai/gkOd/Ag
 CQT67Jyk5RQnEW8mPVvIjNVEyTsxMPEfIujydPWn1MOxm7YaXxcPmzIU9sBkHz3rceTg
 8L1P+ajQiwlylSHgo9EK6ONsreMNEGO6iOqkNU/GGW4BqxdMoD+IOgo+EgQM/Y6ROVcy
 YhDA==
X-Gm-Message-State: AB4q+uH2fsEq29FD8pif3URQ36EIIE2Cabseje0oyaDDCfGp3IRIF1E0
 jSQhHwnsPGD8Ls9CzgdvVvshQp4/SB3SQfEZP1dVTN+FEExzE8Bde8rs
X-Gm-Gg: AZFdTZePRDbAtHPFsEYT1d52rzJTRKzeo1MSsRFNE0olNNYlxiMVXifbGpvsgjIc3n9
 Se6/tJW95ce3RbJLGRkm3zj8NRQn9QuGesk1tZ/OuLu9wfDd1ILnV8b/rbTNjGMqB6B7R7YuFpt
 k+qCnHwnjn2VhnS58zWn/u8VwJxfxmeKlJVAm3Ih6v/vx04of4+eGynsEu6x89RUHLqldODQIeh
 V+oWg05gL4YgXlewH5jw1XpTOgmw4XE80w8j8mEuXC2uzFF/UgSEdFWnWhTrNlGPPFya81neuXn
 dQ+I5pWHmRJ93BycovzNTteQukiuNFvB5V+fDWu5btwn53qTb2iJZIIsD6n/5XJBDRZcrrc7/1Y
 JlOWyR3RfCLxJngwGJnuSg9q4LvMPiQO+u4487d+DNLoFPkfb3IuIiEbx0a1DQU2hUoQXAKQRx0
 +CHCUU3DF+32HhGySfSuiu7Tjiq5jf8WAgyuoS86sFZFOqvvfQHcL2qiCD0zh1RLp4r0MBGDnEZ
 eDFhQvr1z8QFgAMCk4ADPHoS4fdeMgshhrC21qpG/5uz1SStPe0LTn77VlMrhrdr7UWbfDVlLzd
 uO3HV5e6mJOz0igEOk6uaEUldmjYd1u4ZP1SB6PZOuN4tX6EjIw/adu/LWmZMhJh2NqixqUE//T
 e57P8VytVCKq/Piib44AZhS9VV+GIAiZoydKuUS9zRzaz+8M7l5YC
X-Received: by 2002:a17:90b:2641:b0:3bb:8bdf:e30c with SMTP id
 98e67ed59e1d1-3bbbb48d88emr9925133a91.14.1798188450872; 
 Fri, 25 Dec 2026 00:47:30 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb830e7970sm25442701a91.15.2026.12.25.00.47.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 00:47:30 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH v3 0/3] packed virtqueue validation fixes and qtest
Date: Fri, 25 Dec 2026 08:47:03 +0000
Message-Id: <20261225-b4-virtio-fixes-v3-0-642e49f5e8dc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNzQ6CMBAGX4X0bE1pC4In38N46M8Ca5SaFhsN4
 d1t8UJiPE72m9mZBPAIgRyLmXiIGNCNCcSuIGZQYw8UbWLCGa9LzgXVkkb0Ezra4QsChQq0MW3
 JlbAkWQ8P6yFJ58uXw1NfwUw5kxcDhsn59/oylnn3vx5Lymgnm0a0tZRNp079XeFtb9yd5HrkW
 1/++jz5QqvqYKU1zLKtvyzLB+KjJfsAAQAA
X-Change-ID: 20261223-b4-virtio-fixes-e5ebcc912a3d
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62f.google.com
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

This series fixes two descriptor validation and event notification bugs
in packed virtqueues and adds a qtest reproducer:

1/3 Validate VIRTIO_RING_F_EVENT_IDX negotiation and reject invalid/reserved
event suppression flags in virtio_packed_should_notify().

2/3 Track the wrap counter across ring wrap and verify descriptor
availability via is_desc_avail() when traversing direct descriptor
chains in virtqueue_packed_read_next_desc().

3/3 Add a qtest in tests/qtest/virtio-blk-test.c reproducing stale
descriptor consumption when a chained packed descriptor wraps around.

Note: The indirect descriptor checks mentioned in the linked issue are
intentionally omitted here to avoid adding extra branches on the data path
where split virtqueues do not enforce them.

Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Changes in v3:
- Drop the indirect descriptor flag checks patch to avoid extra branches
  on the data path where split virtqueues do not enforce them.
- Clarify commit logs and use packed virtqueue terminology (descriptor /
  wrap phase instead of slot) (Michael S. Tsirkin).
- Add a qtest in tests/qtest/virtio-blk-test.c reproducing stale
  descriptor consumption when a chained packed descriptor wraps around.
- Link to v2: https://lore.kernel.org/qemu-devel/20261224-b4-virtio-fixes-v2-0-3ba57d4dc0d0@gmail.com

Changes in v2:
- Improve commit descriptions and cover letter to clarify motivation and guest error impact (Michael S. Tsirkin).
- Link to v1: https://lore.kernel.org/qemu-devel/20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com

---
Oscar Alejandro Sánchez Lucero (3):
      hw/virtio: validate EVENT_IDX and flags in virtio_packed_should_notify
      hw/virtio: verify availability when walking chained packed descriptors
      tests/qtest/virtio-blk: add packed ring wrap chain test

 hw/virtio/virtio.c            |  38 ++++++++++++--
 tests/qtest/virtio-blk-test.c | 117 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 152 insertions(+), 3 deletions(-)
---
base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
change-id: 20261223-b4-virtio-fixes-e5ebcc912a3d

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


