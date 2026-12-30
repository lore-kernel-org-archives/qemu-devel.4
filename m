Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3D0606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Es+q1rFT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinVh-0001Iu-L7; Wed, 30 Dec 2026 01:50:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVf-0001Ef-Bo
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:07 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVd-00084A-8G
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:06 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f8418cf993so14401735ad.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613404; x=1799218204; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r2n5SXlXMT0ecSWSZDIEQVsgy6kwp1MkWCDU3t23xng=;
 b=Es+q1rFTgiN0ieoyAHDCj7RHe+5wHX479xw3/2xNSw8u47nxh314b47AcL1RFcvO1L
 vyjuuBPH4p012WeDimX80oPtD5pkWnmXhVexIEFwCVQJ2rLFP4o5aYEZkR8S3agkRoM8
 +miu5tNsW2sgUhifNCpe0K5nPEsQQXTaJIlu1LVcjoAEeJl79GOd6O8cYNic8DtMfrAp
 cwl2BDDKVJM4LT+/iDO2+MoKauTQI1Y+gzNF6bbca4LBz6CrxH0vBiedYcjHMrqLW1aT
 kbB1j7tYcVmyn6uJcu2IcWep7o5uWfnT36xVPgohozUVnEkuo5LiCeZ953iQmYkHMaM0
 UnQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613404; x=1799218204;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=r2n5SXlXMT0ecSWSZDIEQVsgy6kwp1MkWCDU3t23xng=;
 b=ANYQu4VCcLkuY9Qp0hlSXjZ6QHQtVqA2YUs5QWjZvz33sGNbWPoXicIcmWXoPZxcBg
 DotTc6O3pRmgEBpmDpMljUSAlE7oWVWaenNI4yyBZ7g9ALzAmjAfSuzgQVHSWR7AQ16l
 T64N+9IS6IFy/6N3ENGeo7Mk8zWH7lZBAVDGRPwkAv9WiyqkyLTkdDn+ARuEMypVz1Oc
 WY2BekQNbnTyS0EWC806SFlTn9KU9oH+Kure/mCyJFjMsA1xiabGWhsNhbXt1KwuiqDx
 KneYK0QvkiJJA8jZ+q9FQ+DbeeJNWddyfGQMKtfqWfKgpW/O0A+BbKDgDSc4U5+t9Qlp
 IinA==
X-Gm-Message-State: AB4q+uFHI8XWNfdNFlZlrv3MBT4vFySedxnDktbCJfQNPxNwX4QY8gXX
 fzq856QCn0QIOmHPVacplEtmO05gPF35sa/P8EooWPeziDGGGbuPVEGftrGvB9pijEY=
X-Gm-Gg: AZFdTZdZKfBRb1jfcAaKCGHduFtv2qrIIJHQOnR6HBkKL3EhP04BneMDdtt1seMmyBZ
 KxO19mdKR4W6UHPPc7+p5710xCXv/NETn5h4WgacnFL0GvQ4WqO4eLdTY2lbJfqS+/LOVpS7EH1
 DStOiLAd54wsTnV9qKZu0X30RE9yjBLfJHwcNdxY3TzFyEtNqP7QXARf876vVsq/fxdF4HbbfOt
 Q/CKSPbqJK/Lvvmgorr4Dr248k4FkD779232bQW03PQlAtC3Tshnc+Xmp0O5FhdthqNeQBqta+9
 kZ9y5DdVkBP8qSENkfb3EEuHhHjUTsnq2r0/4sog5nzv7To5DdwReN4ZfEQsNYlHu2bJM/mhS8e
 AVey9ShuSo9RgpMRevWZoG1iZ2SuLHi0KEJ3RDnriSFkfggTqD54m1quqdCf+5AKc4eXP9DlBSw
 FzIDk+vs1vFFppjX2bYpApAX4m+uA2agHeYkbFImS4nNhT7mRx2ZDJ1ZNCfe4XvXRHE4yioMMQ5
 G9izrTkkpQH7RYEQ1VRki2z6NpY6QpLZ8q/TUwmhV7/ctvQxI1cQYq0NQ8kiJUA1OXEM/PbN3KA
 K8bwnItxgUMwCPYNGaYdE6jJu1NTG/cMp+RZIsbvsRWi8kHeK1sXDtH279/EB/Et8LPJJdpN5pT
 TjSuzpiEn
X-Received: by 2002:a17:903:1670:b0:2f7:12b2:5a11 with SMTP id
 d9443c01a7336-2f7722f9702mr216065945ad.15.1798613403692; 
 Tue, 29 Dec 2026 22:50:03 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.50.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:50:03 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 08/17] hw/scsi/scsi-tape: implement ERASE
Date: Wed, 30 Dec 2026 12:17:45 +0530
Message-ID: <462af036863905e88c92c270a6d76d34868bb5b4.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x62c.google.com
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

Add short and long ERASE commands.  Long ERASE truncates the image at
the current position and updates the tracked exact file length; short
ERASE writes a SIMH erase-gap marker.  Propagate -ENOSPC as
VOLUME_OVERFLOW + EOM and host block-layer I/O errors (including
trailing EOM marker failures) as SENSE_CODE(IO_ERROR).

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: code
[Vemasani Karthikeya Naidu: propagate host I/O errno on erase and EOM writes]
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/scsi-tape.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/hw/scsi/scsi-tape.c b/hw/scsi/scsi-tape.c
index 8a854229f8..2ba8561f51 100644
--- a/hw/scsi/scsi-tape.c
+++ b/hw/scsi/scsi-tape.c
@@ -950,6 +950,47 @@ static void scsi_tape_write_filemarks(SCSITapeReq *r, uint8_t *cdb)
     }
 }
 
+static void scsi_tape_erase(SCSITapeReq *r, uint8_t *cdb)
+{
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
+    BlockBackend *blk = s->qdev.conf.blk;
+    bool long_erase = cdb[1] & 0x01;
+    int ret;
+
+    if (!blk_is_writable(blk)) {
+        scsi_tape_check_condition(r, SENSE_CODE(WRITE_PROTECTED));
+        return;
+    }
+    scsi_tape_sync_to_record_boundary(s);
+    if (long_erase) {
+        /* Erase to end of partition: cut the image at the position. */
+        if (!s->can_resize ||
+            blk_truncate(blk, s->pos, true, PREALLOC_MODE_OFF, 0,
+                         NULL) != 0) {
+            scsi_tape_check_condition(r, SENSE_CODE(IO_ERROR));
+            return;
+        }
+        if (s->has_exact_len) {
+            s->exact_len = s->pos;
+        }
+    } else {
+        ret = scsi_tape_write_marker(s, TAP_ERASE_GAP);
+        if (ret < 0) {
+            scsi_tape_mark_end(s);
+            if (ret == -ENOSPC) {
+                scsi_tape_check_condition_info(r, scsi_tape_sense_overflow,
+                                               SENSE_EOM, 0);
+            } else {
+                scsi_tape_check_condition(r, SENSE_CODE(IO_ERROR));
+            }
+            return;
+        }
+    }
+    if (scsi_tape_mark_end(s) < 0) {
+        scsi_tape_check_condition(r, SENSE_CODE(IO_ERROR));
+    }
+}
+
 static int scsi_tape_emulate_inquiry(SCSITapeReq *r, uint8_t *outbuf)
 {
     SCSITapeState *s = SCSI_TAPE(r->req.dev);
@@ -1094,6 +1135,10 @@ static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
         scsi_tape_write_filemarks(r, buf);
         break;
 
+    case ERASE:
+        scsi_tape_erase(r, buf);
+        break;
+
     default:
         scsi_tape_check_condition(r, SENSE_CODE(INVALID_OPCODE));
         break;
-- 
2.56.1


