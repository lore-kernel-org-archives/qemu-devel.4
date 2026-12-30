Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E47606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzQ8xore
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinW9-0002EI-04; Wed, 30 Dec 2026 01:50:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinW7-0002AA-D4
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:35 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinW3-0003Lp-EN
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:34 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f717c96531so41668455ad.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613430; x=1799218230; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AANzneUFG+SgvyPHziG3rYSNZ95owRZWj2G+Lje0yUk=;
 b=SzQ8xoreVVf9HYx7a6Wc94UwzmxYoi1LyYr4RMYytgbMoR7itdpnIHHEibYaC+ueVV
 MMGgRHCRCAEKo7xB5ooCw893WPsWTekISM/HbEes+LM9XlsnaybfXCcHIxmFXoEUHnFe
 QnulDMriQRM3iXPiLDpRViWXYSg5nm+DGmFlqAzpqnvnYl2AKrNLUoumGsQcefPKx6mT
 mphfA5C7OYlVzvZ+aQvANG2AjozWsqCJmaqF48i+VJfivUoIa/nqqJalf35YMA/Jlqtv
 yWHFiRAbN2vhxtKzADIOn7ho4axffv/XQQjlaauVgnt8qHQU0QKnvsdhBXPUIf5hUCyQ
 6BXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613430; x=1799218230;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AANzneUFG+SgvyPHziG3rYSNZ95owRZWj2G+Lje0yUk=;
 b=etnVjK3lueCKWAPDJhs6Ld1DO2kVeToxlzU8KCharNNV1i7yMv8ck0CK+e87XMYlZZ
 ArY1pY46JYTmxD3hMaby7EHhstuDCY/JGN73ql7i+26nUWHUKn9ac4OApH2R4oUwt+aw
 xx7nfaLFcuEIqYYGX0yozvYX8V/chDgnAwN4cDtsScBEPJUcyyZHWPN6Gig1eqj/7DwP
 DVeulzFKSKzdjeaiIVs0nDej+Tdi7OrPallrzXMgf5VJvYP4yz0b2gUJKCsQz0clvQLh
 W+BiV9a5Yjw8OwZZz3jgCCqHHqMxYLbUwsJ2FwAVA4rf3Ph0tShu7Y8hgZVb1WXsuzp1
 139Q==
X-Gm-Message-State: AB4q+uEfpdhREWzuw0+bufZeRvAU+bMjkDzharez7qr4dUiUJi7gKC4b
 ZmjCp82Ez56pREyAt4yJpbz+zpyrnpDebUTdI9cf9VbZVgyxAMh6E9dLZspKK9Mz/lE=
X-Gm-Gg: AZFdTZeq9nRSKw/ex6n5XHi54LCzfa45q6drseqp7zzfl6E0M27Y2ZoUhEwPmDOcvul
 MvIVGfHSnPdG9M1CpdRJx0gpEn4Y1VMbL66hQEE0IlTxzLIIGkwVXJNTDuuENcrJWp6gjCen1H9
 Qqs6SPkHwDEmsf4DmpF+Ia+IYoWe2pYdsj9IwxUKcWB1Cihy7maSfFGODZ0gSzt+/J+j+epPGga
 7GkRyHHbjV2ap19cOZN/GtJZNHMj1u7Cqa0ibwJg/MlMKPS41fh6UC2o2Vp2a779mCnqwCIWCBQ
 17dkbZ3nMM+e+O1FVpuPxLpJ6c7D3/YmJeFGGg1iLbotTOmv3gfdgpWSV5RTRQJCdG/UQ4GyHhC
 FV69J397Mu316/OpvYK3ULbCneGg+xvUoLkHL8Vy3E9Bn8MKpfWudHqT4EOULuNwpjUNuYEjF5g
 LOXiEZuGwmzMG5SK2/eaecXYPxl4sOygSNT/9a9EH3A+/EErw0x010wEh/Uilf4LFcu1bPlHP+N
 oqkTIGwOUO/9pVmyaYbetKI7t9cvSGIpi//savA5DwbVzkgLNLRPGiMc6ylVBYpAeFu93PpbsO6
 S1RjIMBFm00uqaMw8cQ/ptAyPC9O6NANqY6axYyFC172MFIXjs2/HKh+ESQfbJ28YMuhcUbfQp2
 7X2MIBMaw
X-Received: by 2002:a17:903:298b:b0:2f7:2ea6:e6f2 with SMTP id
 d9443c01a7336-2f77215df75mr202764835ad.54.1798613430022; 
 Tue, 29 Dec 2026 22:50:30 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.50.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:50:29 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 15/17] tests/qtest/virtio-scsi: prepare helpers for scsi-tape
 testing
Date: Wed, 30 Dec 2026 12:17:52 +0530
Message-ID: <9fe25ac68e6ee924cfa7d3953277f2e8fdf71b52.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x633.google.com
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

From: Craig Lalley <mr_lalley@yahoo.com>

Copy the data-in buffer out of guest memory in
virtio_scsi_do_command() so callers can inspect SCSI read responses,
and split queue initialization out of qvirtio_scsi_init() into
qvirtio_scsi_init_queues() so devices reporting a SCSI bus reset unit
attention can handle initial TUR independently.

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: tests
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 tests/qtest/virtio-scsi-test.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/tests/qtest/virtio-scsi-test.c b/tests/qtest/virtio-scsi-test.c
index f82b7e5de9..efb3268438 100644
--- a/tests/qtest/virtio-scsi-test.c
+++ b/tests/qtest/virtio-scsi-test.c
@@ -61,7 +61,7 @@ static uint64_t qvirtio_scsi_alloc(QVirtioSCSIQueues *vs, size_t alloc_size,
 
 static uint8_t virtio_scsi_do_command(QVirtioSCSIQueues *vs,
                                       const uint8_t *cdb,
-                                      const uint8_t *data_in,
+                                      uint8_t *data_in,
                                       size_t data_in_len,
                                       uint8_t *data_out, size_t data_out_len,
                                       struct virtio_scsi_cmd_resp *resp_out)
@@ -110,6 +110,9 @@ static uint8_t virtio_scsi_do_command(QVirtioSCSIQueues *vs,
     if (resp_out) {
         memread(resp_addr, resp_out, sizeof(*resp_out));
     }
+    if (data_in_len) {
+        memread(data_in_addr, data_in, data_in_len);
+    }
 
     guest_free(alloc, req_addr);
     guest_free(alloc, resp_addr);
@@ -118,11 +121,9 @@ static uint8_t virtio_scsi_do_command(QVirtioSCSIQueues *vs,
     return response;
 }
 
-static QVirtioSCSIQueues *qvirtio_scsi_init(QVirtioDevice *dev)
+static QVirtioSCSIQueues *qvirtio_scsi_init_queues(QVirtioDevice *dev)
 {
     QVirtioSCSIQueues *vs;
-    const uint8_t test_unit_ready_cdb[VIRTIO_SCSI_CDB_SIZE] = {};
-    struct virtio_scsi_cmd_resp resp;
     uint64_t features;
     int i;
 
@@ -142,6 +143,14 @@ static QVirtioSCSIQueues *qvirtio_scsi_init(QVirtioDevice *dev)
     }
 
     qvirtio_set_driver_ok(dev);
+    return vs;
+}
+
+static QVirtioSCSIQueues *qvirtio_scsi_init(QVirtioDevice *dev)
+{
+    QVirtioSCSIQueues *vs = qvirtio_scsi_init_queues(dev);
+    const uint8_t test_unit_ready_cdb[VIRTIO_SCSI_CDB_SIZE] = {};
+    struct virtio_scsi_cmd_resp resp;
 
     /* Clear the POWER ON OCCURRED unit attention */
     g_assert_cmpint(virtio_scsi_do_command(vs, test_unit_ready_cdb,
-- 
2.56.1


