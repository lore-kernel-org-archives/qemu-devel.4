Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2BC606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4qykawj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgfJW-00065v-1T; Thu, 24 Dec 2026 04:40:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgfJU-00065c-Qa
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:40:44 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgfJS-0005hd-R7
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:40:44 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so1363067b3a.3
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798105240; x=1798710040; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WawMGJlR7kOtZwySRWrBev3s3FomZWpeHAW15MUtOPc=;
 b=Q4qykawjpKwON7yakBzQdn9MKjFwqgveI67WEn9fqTwY4TeWmV6XDRvuB/LiI9g8de
 FSPnu/nNcrdoieUjcIfIkl6WZ+Ky9yOPEODo7GdqKYl+1UYnOXIxX+dXGvGqGMjghbKt
 MsN5CM7Iouw0WOEUo8V/gbJ5NM+GUtH2PHBb2siORZ9p8ZD5Usixz6wrUySVFPLMu0RZ
 pulLLz+Eh3mXNjS3k3DAr42wQYuexlL1SGH3jBjM6oAZjTWRRf4e0csqpA4MTNnayzGQ
 vEDa+eyExOEbMYGp/D8DTKJzkbKt4OjjkLsi9HDpY6up6NsXlwgbxfWSsk/ZyHI5z5Rp
 AEBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798105240; x=1798710040;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WawMGJlR7kOtZwySRWrBev3s3FomZWpeHAW15MUtOPc=;
 b=ADk2Bz/CGV0rX1zhR4+6Z+LC2oKqcmM8GLuRBwkWwEB8g7y46hJ0m0IOuRU8DT1Hbf
 9OSUpweRevt8I6kBGK6R5efYlrhIDe3XgyjoaE0imsswmIbKD26I/Z+Eft2cL0hilQXs
 GIJHfiyrn0PnPPU9s6G13cYDO/k0UEkNDiWJbP3Z5HC1H7HVK6eR4v/q1xY3BcpEsgEo
 HujwgcJasVgZAkxbipOVnV3Jck0YZ08ua+q9NItPlohNiH/XlYRwmdrRUC1VFTOwxVQf
 qa5xSLGqIRlUmfDJgeQES+2iMzYjZfqrtz0pOTFi4AGtcihCGLO8Ln5TPQFtbc9LMmMy
 HGUg==
X-Gm-Message-State: AB4q+uHqV9IFS7mpTx0AIMWvqajKbKGvti+3QgJxTtr5EShk9Qqqarsx
 Y+UKdsFdNvEOUXUxHUJGzPJe9FjbMFg+PFTPrd27KJ/HqIf0LotBXOr1
X-Gm-Gg: AZFdTZdn61dyu5qiB1I+IqcEsBlktZzPLyob6PpTZc0nrhKyQokTNR/5AUzoQ8Yt7zz
 9ouH8MPa61Qu8ps586m03s3j1mp1EMsMgp7QxjE5HtKXF9dv+QcSUlkWQDpRTvvsrHWmuV8wJT6
 meuu4xxA7tPtKeujzQ83UUN5NSIHykjZMELnvam66BQz5zsfMlAfqwft0cFIL9mg/Ijj32a+VmZ
 5xL2EZZv43aVOobIAUo/hGr1ovNShEDWwLbNtopl3rettHGwb66WR53S56lFHRqtLZ04ynXn7KE
 pdjbRrbl1gUK09FJUZ1LNWxLtCQFGIEc9wPSeeZS5YUmkm427/BCIldMAurt1YjmBNTDZbX7EYs
 WPlr08Gg6MSaQ4G3ezqD+ZCg85WfMvHzAA7tnQ7mu/Sv4xY1CZVzBVAqif6JAcFk1DLEgYUdvwu
 yPBq5WOc2bRZ4WGNubfR9DlRuQphCtDdjTNTIHXuQRemUoPcMu3Qff6uJj6HBNEIjtPrBwUtb2E
 WU0iiNE4m6NVlPTot14JQG4WuZzet5BoN7XWbv6Ej9UMJ3vNYxp07Xqmm6aYa/2Vh0BtPdQRIQ5
 11cyrmGTyoXcKsWH+16PW/3HX10iPpKyXpZ9nRgUfwnzLLDahJyvw2cTOJtYGU4E8f1XhsIGre7
 lGG1jImI/BQ/NyXItRpcRFY/tnzaUG/C5+PMPRPilqYpabWTB7j/KFb7mAaJZtf53RraeRAGlj2
 0=
X-Received: by 2002:a17:90b:3c84:b0:3ba:c5e7:94ea with SMTP id
 98e67ed59e1d1-3bbbb4b9309mr6342128a91.46.1798105240359; 
 Thu, 24 Dec 2026 01:40:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6b229c3sm27600133a91.7.2026.12.24.01.40.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:40:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH v2 0/3] packed virtqueue validation fixes
Date: Thu, 24 Dec 2026 09:40:24 +0000
Message-Id: <20261224-b4-virtio-fixes-v2-0-3ba57d4dc0d0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6CMBBEf4Xs2TW0VAKe/A/DoZQF1gglbW00h
 H+34Nnjy8ybWcGTY/JwzVZwFNmznRPIUwZm1PNAyF1ikLkshZQFtgoju8AWe36TR7pQa0wtpC4
 6SNbi6AiSdG9+7F/tg0zYZ/bGyD5Y9zkuo9h7/9ejwBx7VVVFXSpV9fo2TJqfZ2MnaLZt+wJfc
 fbGwAAAAA==
X-Change-ID: 20261223-b4-virtio-fixes-e5ebcc912a3d
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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

This series fixes three descriptor validation and event notification bugs
in packed virtqueues:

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
Changes in v2:
- Improve commit descriptions and cover letter to clarify motivation and guest error impact (Michael S. Tsirkin).
- Link to v1: https://lore.kernel.org/qemu-devel/20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com

---
Oscar Alejandro Sánchez Lucero (3):
      hw/virtio: validate EVENT_IDX and flags in virtio_packed_should_notify
      hw/virtio: reject invalid indirect descriptor flags in packed rings
      hw/virtio: verify availability when walking chained packed descriptors

 hw/virtio/virtio.c | 60 +++++++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 57 insertions(+), 3 deletions(-)
---
base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
change-id: 20261223-b4-virtio-fixes-e5ebcc912a3d

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


