Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FFD606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvdT/8DE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgGtq-00042z-9U; Wed, 23 Dec 2026 02:36:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgGtp-00042e-Au
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 02:36:37 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xgGtn-00035H-FV
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 02:36:37 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f3f8e00920so9407675ad.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 23:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798011394; x=1798616194; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qSEWFTqMTDNX7S3YwBrItJkVO1bBgaehXQLoGmHFhBo=;
 b=WvdT/8DEXXiRnKIok3/VJWPXJ/1A8eyxd8KQaCP8btyDRk1J+e04K2F4FSm5pcficM
 r+JPWSw1BtpW6aVDhxxDTWNFB+/xutBOOKUZOsPpLyStPx45XSc4ie5CFUPh1qkyoU5k
 D1leYK5iou0jlYeh+OnebcP+kG7JLITqk8OdpfWhbdWB4GecGtO5zP9vH3x/Vd6QW9qm
 X8wOsB9DHS4WT2ihMqufA8Vu0mcIYTXyOjnRB4luZsfXSabcfdd6bOFg5RIolLbIbofN
 rvlmLw8/0rq/SoEVNJSWJoAp6LU15ZlEPtyZ9Slzl0BywX8PlbaZubrUaCXPOUlwAk8w
 4srA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798011394; x=1798616194;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qSEWFTqMTDNX7S3YwBrItJkVO1bBgaehXQLoGmHFhBo=;
 b=Cn/wpxAr0I9KT8nZ+Jx4JUr4CuliuZcsbeEfidk6ln+2jhEX8ViJbZLLneX/uWx/f7
 07ywPDpK5JHQ8YLUou48yO/pjc7VPbivRFBtmIqfV/9R9X/VWT6JAiZ+qmHqGjajeqoH
 H+UyMfDpmkf1XW25IWWnwSFF8aOL7UxQmemMSCzb5KwE/3axK05bnAOt0iv5xdKSmL/R
 v5CMAbg+qtNRWBBXmBQj8f6X/kG32H/pk+IWsJg6j9i/XhEzxzExjFXsFbghjaaXJnR5
 /GTgCnde7loOMxBrajXNo6jH8+n2Umzhm5P273Wq/ryml6bz7Tb2dRTOmQp3IGYPckEc
 rYmQ==
X-Gm-Message-State: AB4q+uFj45VnCbirSekSd+LwsXLlGBy+P1aqcHJH1PEzAjku8cYgkHx4
 qko9zz1V2MGkF3BfPZjAJGq7HmIAP9UyJvHYr7Mzm25tpagMVlfKFCFNPT8llw==
X-Gm-Gg: AZFdTZetw7PwoWMkU2ptoWlIJ0bojkwpB0WJfkC9fWG6Fnu2yiVrEF+s/WHpSBMz3BZ
 4tJHCH0g4UF5haWIj6PDC+JGE3R9cDlO/lGs7aAPFKwxTzUgHjXQ1Up8sG0FWGhPA8N3MwwAiop
 C3k8TSDu5RrUKGCHr1w6sf88BCNZ/+z+YHkpys6C0odETCZEWmnOurDLdFqZ04ze4Zirzb17RMP
 5t1rPZYHF3ZFSBPn0GR2lfHrvT76L6cs2CSfK+a8aewzgERUL1CuWGu1fbKCMDYkAtj6Z0DoDvZ
 kCDmOVoNOGONmh18fqVdWkjmOEW6p9v53BPxQZLA+dey6sVpvbnw779t/0uW17C9rDSmhGMG74I
 +OiWnvnKBbcw9P69GSbicM7x+TwLAPbfWcSR4j7zzTnF6lBJzEEy/5X7XS89+yfF+pP49VLssZ3
 1FdbLeNYNbus/805FV4cEcxXLzsDenWRdds5s2XqfGQ8A417XoQQq1oh/zce2uaSls69/qVnjd5
 HCVITwGQPvmadtDw2waRM1SRZEPOW6H3qZuvYTJE8eiBIpgXAU+FrQPltgwxsVXTeKyG5d4GYWz
 fNa6ZBQsElTyULT3E0xR3VTNTz7rHA13ENQerxkAVRZAIpSnSTiObLqhUSGLWS+5z5n9KeV5RHK
 bCQDc/w52n1OQXqZbveLUjoS1PDk5jDs9cLxqH+lgg240sHCymCRS
X-Received: by 2002:a17:902:cec8:b0:2f7:3e9b:c612 with SMTP id
 d9443c01a7336-2f77225aa94mr31173755ad.28.1798011393551; 
 Tue, 22 Dec 2026 23:36:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7882f4b09sm15894525ad.33.2026.12.22.23.36.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 23:36:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 23 Dec 2026 07:36:23 +0000
Subject: [PATCH 1/3] hw/virtio: validate EVENT_IDX and flags in
 virtio_packed_should_notify
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-b4-virtio-fixes-v1-1-f488396448fa@gmail.com>
References: <20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com>
In-Reply-To: <20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62d.google.com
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

Per OASIS VirtIO v1.2 section 2.8.10.1, VRING_PACKED_EVENT_FLAG_DESC
(0x2) is only valid when VIRTIO_RING_F_EVENT_IDX has been negotiated,
and flag value 0x3 is reserved.

Currently, virtio_packed_should_notify() falls through to
vring_packed_need_event() without checking VIRTIO_RING_F_EVENT_IDX
and silently accepts the reserved 0x3 flag value.

Ignore event suppression offsets when VIRTIO_RING_F_EVENT_IDX is not
negotiated (notifying unless VRING_PACKED_EVENT_FLAG_DISABLE is set),
and report a virtio_error() on invalid/reserved event flag values.

Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/virtio/virtio.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
index 70779fbd56..2f1a6bee19 100644
--- a/hw/virtio/virtio.c
+++ b/hw/virtio/virtio.c
@@ -2691,10 +2691,17 @@ static bool virtio_packed_should_notify(VirtIODevice *vdev, VirtQueue *vq)
     v = vq->signalled_used_valid;
     vq->signalled_used_valid = true;
 
+    if (!virtio_vdev_has_feature(vdev, VIRTIO_RING_F_EVENT_IDX)) {
+        return e.flags != VRING_PACKED_EVENT_FLAG_DISABLE;
+    }
+
     if (e.flags == VRING_PACKED_EVENT_FLAG_DISABLE) {
         return false;
     } else if (e.flags == VRING_PACKED_EVENT_FLAG_ENABLE) {
         return true;
+    } else if (e.flags != VRING_PACKED_EVENT_FLAG_DESC) {
+        virtio_error(vdev, "Invalid packed event flags 0x%x", e.flags);
+        return false;
     }
 
     return !v || vring_packed_need_event(vq, vq->used_wrap_counter,

-- 
2.53.0


