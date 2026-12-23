Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F81606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yothKpCK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgOWY-0002pN-RO; Wed, 23 Dec 2026 10:45:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xgOWT-0002o9-1x
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:45:01 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xgOWR-0006DV-1m
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:45:00 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c8e8so1273692f8f.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798040696; x=1798645496; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=iDNVWvFWX/IdqbIFvcLOk55hgQB8xUGuiQS140Mhd4g=;
 b=yothKpCKJbSGG0eKrvuHmVy1ujeREfajIMLFHyESHSTKwlpXh1v/oU/m6OEmhKjSMD
 oRJa+nXKMCIYDQS7u2R7bw7GVB/JZ/d7A24ORCWarktlQ11XPRYhCPoi/Gn0jZuOqo1U
 RGhJ4PjvwsxZ9CUqCKoao29bYXQVH0n6kqyGXNQItJbTxR40MjnylnVWBgEYkSa5x3FO
 MRRyegkh0rVM8IuKVk4LztdwqAOx/6f/nYbROc8ADa3yeDH03Tp7+++snNBGQ/4IgWCu
 AVbi0u743kODTE7NjN7p2v33L7f+7TpjxAndGeUD4fy8Zbz/NzX7Nr/0/qTixl0RWCF7
 c0vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798040696; x=1798645496;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iDNVWvFWX/IdqbIFvcLOk55hgQB8xUGuiQS140Mhd4g=;
 b=EbO1ad4zdDB6/KxM5mF7unWJpC1c81823VG+LfJ7dkCo9SPAKJPZyx5OiDmmzP9x61
 tHZE60PuPdnq2bUB5yEa1u6i8Nxffe04JdZGdVtZ0zV67kEXNzcMLb2bZXAYQDRhU5Hx
 WbQTQwnLeAQYZpuN0BXMhxOyT9QcE1yXQeYQ5xQZQxwrg0H/hZGk4FW/VljimG0wA5KG
 NfT1v0CSWBRj8OCR9X/kMF/XGb9D3rc1WG6mJUIINnvTgEHp/OXnD2TbB2X4Hb4rHWAD
 ddzmu0JqzqW0MAthB6HuA97g1XzXAKO0xuN0OHEqu8YFeWtzsg6jlW2J9OxyoMAuKk+U
 S3ow==
X-Gm-Message-State: AB4q+uHG5BbzH5zTL2+r0vYg9hBs7a5rtRoZmph9Cy6oyT1FZgp0qfWk
 a57xvdGcmktGaLmXqMqOUa4pxDx+51DLbiPnrrA3FfHeNtcqeupYrap/EkKCStrtSqI=
X-Gm-Gg: AZFdTZch2xnS4I2w8NSh3bpQKgMbf33JhVEtb+bCZfrXzpBPl+01Cm6gWutj4atVddU
 3QOtkyGqX9dOJ1cBaLiF6kTwSEsRu4VVR7xv0seROFCeGHv6rcAmNannrkvQ2q+gv0zKAqMYNAV
 3Fh+uo8wj+8WMML7sAOFFe/NXcx6aTI4bk8vRh+EK9sDtNa+k52PK6hrO2dHf8lU564bx0OM/vd
 tm0rwBODQdJvybDYuD4yf0bvrLo5Len8zyqpTrK+rVo84lwNKUivNya+iIda36ckbNiGWetjPMr
 nuAdF0T9Z3kAPZoxd9XaGksH3hPmY/NPWirgXkvcYUlNLXlLrCwYE4m2XHUWGhMb8aGgr44/mEC
 77Npnq61gOWN15MS7Y0134DlNw/dmGaqoWV4fefO0uXPz2DTtvre45ZXTbYpEXEiI2L8ThAG+Za
 AHIfjhdK8UNJ3glG8WeMQnmEfi9iPr12sEQfKc7K+pwjO5/E6ukOxkfrsOGN3U0MMyTgkC00k2X
 KW3nBfysAr6y3yoxok0kfBzKRitzvk9YVekHAcrQo8pEKYc7Md9L6SoQmCBHg8e51mscUbWc6K9
 7nfDfmV+4Z8c/OtrMGN3wEfN56AgifqX0LJSxDsWwAvW0LbbPEJ1XVQ=
X-Received: by 2002:a05:6000:2382:b0:4ef:dad9:5848 with SMTP id
 ffacd0b85a97d-4f00dee9fbdmr11965512f8f.35.1798040695116; 
 Wed, 23 Dec 2026 07:44:55 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:66d4:a5ec:4a17:de30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efd74898d5sm24616626f8f.25.2026.12.23.07.44.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:44:54 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Subject: [PATCH v4 0/2] Add partial support for SMMUv3 Root registers
Date: Wed, 23 Dec 2026 15:44:48 +0000
Message-Id: <20261223-jmac-smmu-root-registers-v4-0-8bde347fe9e6@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHDsK2sC/32Oyw6CMBREf8V0bU0fUMCV/2FclHKBGqHmFhqN4
 d8tGqPGyHKSmXPmRjygBU+2qxtBCNZb18eQrFfEtLpvgNoqZiKYUJzxlB47bajvupGicwNFaKw
 fAD2tTFJzEFrJMiVxfkao7eWB3h+e2Y/lEcww8+ZGG5cOrw934HPvpVH/NYFTRiHLIc+zopJJt
 jvZXqPbOGzI7AniTeJi4XAQkVQYYLXSOmXFL0l+kpY+yUgqE6VzbdKiVNUXaZqmO1fa5ZFnAQA
 A
X-Change-ID: 20261015-jmac-smmu-root-registers-dc4f1e2a63b5
To: qemu-devel@nongnu.org
Cc: Eric Auger <eric.auger@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Leif Lindholm <leif.lindholm@oss.qualcomm.com>, 
 Gustavo Romero <gromero@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Jim MacArthur <jim.macarthur@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
X-Mailer: b4 0.17-dev-6be7c
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is preparatory work for further SMMUv3.3 features including RME-DA.
We are adding in patches originally authored by Pierrick Bouvier 
<pierrick.bouvier@linaro.org> and Gustavo Romero <gustavo.romero@linaro.org>
in a way that will avoid conflicts with Tao Tang's current SMMUv3 Secure
state patches. Since Root registers do not use the banking system, this
should only conflict around the offset check near smmu_write_mmio and
smmu_read_mmio.

Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
Changes in v4:
- Migration state added for new SMMUv3 Root Control registers
- Offset of the Root Control page is now a property of the SMMUv3,
  set by x-root-control-offset. The previous x-root flag is removed.
- Specific trace functions have been added for Root Control page
  reads and writes.
- Correction of ROOT_GPCBW to 64 bit.
- Offsets into the Root Control page for smmu_read_* and smmu_write_*
  now correctly have the RCP offset subtracted.
- Link to v3: https://lore.kernel.org/qemu-devel/20261126-jmac-smmu-root-registers-v3-0-b46a8ac59b6d@linaro.org

Changes in v3:
- Added missing header to sbsa-ref.c.
- Link to v2: https://lore.kernel.org/qemu-devel/20261125-jmac-smmu-root-registers-v2-0-9ce0f6aa5097@linaro.org

Changes in v2:
- More named constants for SMMUv3 register layout.
- x-root flag for Root registers; off by default, forced on for sbsa-ref
  machine.
  This controls the allocation of the extra 64KB page for Root registers.
  (Thanks to gromero@redhat.com for the example code)
- Root registers are cleared on SMMU reset.
- smmu_read_mmio_root renamed to smmu_read_root, similar for write.
- A couple of other typos raised by the review of V1.
- Link to v1: https://lore.kernel.org/qemu-devel/20261016-jmac-smmu-root-registers-v1-0-e78e8879d347@linaro.org

---
Jim MacArthur (1):
      hw/arm/sbsa-ref.c: Increase SMMU space for Root registers

Pierrick Bouvier (1):
      hw/arm/smmuv3: define Root registers and x-root-offset flag

 hw/arm/sbsa-ref.c              |   4 +-
 hw/arm/smmuv3.c                | 303 ++++++++++++++++++++++++++++++++++++++++-
 hw/arm/trace-events            |   2 +
 include/hw/arm/smmuv3-common.h |  26 ++++
 include/hw/arm/smmuv3.h        |  14 ++
 5 files changed, 347 insertions(+), 2 deletions(-)
---
base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
change-id: 20261015-jmac-smmu-root-registers-dc4f1e2a63b5

Best regards,
--  
Jim MacArthur <jim.macarthur@linaro.org>


