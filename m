Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB68B606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=elpgWDHE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJD6-00050X-Io; Wed, 23 Dec 2026 05:04:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qingwei.hu@bytedance.com>)
 id 1xgJD3-0004zw-SS
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:04:38 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <qingwei.hu@bytedance.com>)
 id 1xgJD2-0007DH-2t
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:04:37 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f717c964faso14816615ad.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 02:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1798020268; x=1798625068; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QSfoKf4J0JeeoYav0PM3becwrzAhJKHHBAjlOyAyzSM=;
 b=elpgWDHEYuwTd2OLichT17IxVvpS3VzxQu44syhkvZJhZ0DkDK6vSIOGABmN0CZ6gy
 MVt2WkUaBJMpzP232sAx8EwOOEBhEDguRwbQKKY8jvYVraVEj+6Ji0yb1xKtvxaXOjAl
 FakaviCOUWnEZ6E3PA9jpwIQ9WKTr81gkuf7lUAzSmNsASqnp5FDu+Kxnk+pxINU/HJX
 v1S9obmVSmrmyOClwJhxVXLoJH5JnT3oQDu3+2EyrJbYR/p0itpejDn+rbtj6LYuUDfd
 rYCNKDb4zHI9NWeTKk7/Oa7GLvF08kI6L05Tqhf83Q6MU4rG/LF8IcStWejV0SszSCJJ
 Bo3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798020268; x=1798625068;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QSfoKf4J0JeeoYav0PM3becwrzAhJKHHBAjlOyAyzSM=;
 b=ddB4/f4oMbTyBpRS7GZL/+Ue0QsxriGeIAALTL+JySViBC4VSX4dAbToT3Q783alEj
 fej17sbYnhAsz4aLcCn6MyDpOxiX4eyNbLxkpyw25yuHt86PKOKym2NlJpSWPK8+018r
 gjltzyrGAHniYG3DPiCU8ly7TU+amDOLB+2zvcr73DVv1SPYhJxOJbbmEi9djpWAKRVJ
 gbfjWzN+ZzgnJphLJFMcB7I7M4dJTmbeTLZ26mZWDHT5zelb22IO4P7T6KBPWtoJVojj
 Kg4kUmZDFeOEfYGLN+4jqG7qGVsFsILDbMhBXovXg7S0G3awxi7EIKIIYR/vRC+aOe2s
 eTzg==
X-Gm-Message-State: AB4q+uEzkJthDSwFW4YujmkhEr9fOqC/cd1liNOXOiyRWub2BzyBN44C
 DTobEKwAN31gD5Ypq4qXi8k8z5e+A7bLhwzhQ1fTuwnzfkI7sTwQ73i/IwOwns0ddEUU1vd1FXf
 BQfb6v3U=
X-Gm-Gg: AZFdTZf265l2FMRAQqEzt+9EtLK53cay2alnQk9zWC7SzxLBOgm5BzlugOMnmMc5NPI
 Y5/KIKeqeHmbTPc7+66SDhSE5ljvRwt9+83QQFBew58uoyUMXY4ZgmOUNm4p8e8/+x5zJ52C7Ry
 fWI5B0HiNYLHfZelGYbMIMkxR/KdttJJeaW/e2qFxJfFffRPb4IcQpJ0/Od6o3zzzSOKdGV51s5
 dU8RlXOpZ0HoJJqjgrpg3zbD0Qh7zpEjJznbd1bG+hDtvvmEVWxDdNysbYcO8Ah6EOGlPNMnexZ
 OuS0DavCCGVoHNgX9dpPaAK/9ifALVCvWBEpVFmAZsEI07F+V66zT5Iy2vWYFDi6TVjr/BHFxN9
 9thDfS0sYOpCzPF+uSoY/D2VTlrOJScB6qBvISqF9Ekc2IQyKjJA/d42Mc5ISbzOuNs0OZpUiu6
 Q0hNQ42atSmAQbKdNA6Ipz+5PovagffZb068qP3uszV5z63mi8e1ttQ4eYr2oZUYG9INvu/hwGY
 kGs9yt4fdmtE1mHHBCKVQsBZXlRDDZNLALhtDBGs0UgNw8kXpo+stelR+Vn/XD3n0+WiEArIB/4
 57JgAgcDUyJNteVND5hw/w3Qz8CpzvaxZ3B1aaaVPG1gcUmTpayoIEdk6ziwgMWM3KW5
X-Received: by 2002:a17:902:ea0e:b0:2f7:551c:349 with SMTP id
 d9443c01a7336-2f77210dab2mr45822265ad.5.1798020268507; 
 Wed, 23 Dec 2026 02:04:28 -0800 (PST)
Received: from n37-012-226.byted.org ([115.190.40.8])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a212433sm89386315ad.15.2026.12.23.02.04.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 02:04:28 -0800 (PST)
From: Qingwei Hu <qingwei.hu@bytedance.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 david@kernel.org, mst@redhat.com, pbonzini@redhat.com
Subject: [PATCH 0/3] hw/riscv/virt: Support virtio-pmem and virtio-mem on RV64
Date: Wed, 23 Dec 2026 18:04:14 +0800
Message-Id: <cover.1798018851.git.qingwei.hu@bytedance.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=qingwei.hu@bytedance.com; helo=mail-pl1-x633.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V virt machine in QEMU does not yet support virtio-pmem or
virtio-mem. This series adds support for both devices on RV64.

During initialization, the machine places the device memory region
above RAM and calculates the upper address limit for RAM and device
memory to leave room for the high PCIe MMIO window.

Both devices use QEMU's existing MemoryDevice interface.

Qingwei Hu (3):
  hw/riscv/virt: Add device memory region support
  hw/riscv/virt: Enable virtio-pmem-pci on RV64
  hw/riscv/virt: Enable virtio-mem-pci on RV64

 hw/riscv/Kconfig       |   3 ++
 hw/riscv/virt.c        | 105 +++++++++++++++++++++++++++++++++++++++--
 hw/virtio/virtio-mem.c |   1 +
 3 files changed, 105 insertions(+), 4 deletions(-)


base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1

