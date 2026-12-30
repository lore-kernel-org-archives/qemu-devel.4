Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BAD606A683
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvSrZ1CU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinVg-0001FE-3D; Wed, 30 Dec 2026 01:50:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVd-0001Bn-NX
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:05 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVZ-0007st-R8
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:05 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f738ca2c22so41427055ad.2
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613400; x=1799218200; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VptlDr0WnaygwGM0AakCHbWGxQqxovjPJZUKUZ6/ROU=;
 b=BvSrZ1CUZkzkUfuYM/pBBvlPc3NlubIZK89mOTO4KGyCGrnqFE0BzHhBjD3/a7bf+c
 rs/+ebYJBvRjUCwtDZpHJLiMbTuvbZH/iHwzNn3ibP4fJ/24Oim90d00TemCQ7+9ZkpZ
 UrLwpl9LBhhqVb0KlvMotFSsbl0JII9oYuJaeFr2FSFqDFxN6wnWFuTQANflT6kUHKhv
 ZnvskSTfrMVhI3WokWkOUxuhs7Q5z51OiYyRUnesnp8S6NlmfcIijGwVMq53oDDC3BiC
 XAHzt1BF2IA9fYv1X1AY38JJm3bh0+fleE/++69QXwW3pDGeCiQEybnrDrbUv6oTvPxb
 JedA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613400; x=1799218200;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VptlDr0WnaygwGM0AakCHbWGxQqxovjPJZUKUZ6/ROU=;
 b=vmcuqSC4Oh82Z8raTcwwoFuAVTYt0fG2i4I6YeU2hTSVndwT0YRspAIdkVGuVqJIaq
 PHk6dCJpOuNfPbOsr9T+65cW/bwYnHDbA4QxPJTtHA2VvOzFhW3g0RItI+7XBrfF2yxi
 m7B6zvb74PZZGAVE7Nn/eZlTIGECL+okVeVv6fQIUYZwoBoG8D0vcMo2hjPZ2yL+dZCG
 FsoDgQlh1W5NmB3a3pVrUvNI0WDWM7a9kgeAb2YN7vRE2/3f66S7g5b1vv0OYDetB9hz
 awPcwiPrXetkcyEP7DdQsmUGSfTy9/wNOecdL1cBHXe4jiMBbzU3Afq9j5ftxf+HQrVf
 RX3A==
X-Gm-Message-State: AB4q+uGMyKl1T7V0a8Ye9covmdCPaUkH/3duh+LEejPnj/FR3XO02wp6
 z3URajbiJt6LZF+Vcv1w9j+lDxlqIsWB+tr/C1eheQwzUjmi5qTjLnFawy5sGS43pgw=
X-Gm-Gg: AZFdTZdJBrT0quImTqZyUBbrymKVQuFRW5Z540qxSROyHSDMBC3KRssZDZf9edMfrZR
 oHOxsgjfqpbvV5rUfmFBqpfOVa7A2UGFl41Nb7JqqCCtc4wKV1prXL17L3mGpnkOGPWYmNAifmp
 rO6exouHNpeotu3wUCOq9XtZRuUPR96eAiL1vtOez229tdDOIjrA6LvUPLyrcyZckeIM0mWxiCt
 3jgO98CpW8EyDuMHdjQ4ynHZz7F3cdngDBtX8npXILdeauRr8K8gFqB/syH1TRB8U7jweYyaGL7
 hqQkWOd3kV3wa6kdHThf1Fjrqt3z2/aFZGWctPlZoUMXie6g5C/JelDG37BHyYQmv5i9pVnYfYt
 uAkXvwvBidj9/Et7FECAWJs/2cgVCSZLQWrebJkT/hgUYdNltZSxv5lSYmXDTbPqw9BvedP3rl8
 4XTRo290J1KnKDGENSJj5UeSnfpmu7GRCbuN3bkvXSCSpYY47CvqPiiyLCDtAs5JHSTycqcEEGi
 yKSFshBgUHz8oEMPoG8GIuXNztJjxREMbKW+09cXr9fVgiHbyqhyJeuuxVMMMdmeEMw8DmeTIYF
 cb0Qp+WoEPgKuKfoDdGTmTn0iiHBHvDfFJvEp+VxSnMy0Je+812QJNt04jb2+rMzAxWyNI8Nv5F
 EqEra2Ewl
X-Received: by 2002:a17:902:c94b:b0:2f5:a1ce:67fd with SMTP id
 d9443c01a7336-2f7722fd21bmr209654625ad.30.1798613399930; 
 Tue, 29 Dec 2026 22:49:59 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.49.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:49:59 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 07/17] hw/scsi/scsi-tape: implement WRITE FILEMARKS
Date: Wed, 30 Dec 2026 12:17:44 +0530
Message-ID: <9829d242004b79c05cd05d41f114ce2e4bae1ce9.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x634.google.com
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

Add scsi_tape_write_marker() and the WRITE FILEMARKS command,
handling zero-count flushes on write-protected media, early-warning
reporting inside the early-warning zone, capacity overflow with
unwritten count residue, and host I/O error propagation for both
marker and trailing EOM writes.

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: code
[Vemasani Karthikeya Naidu: propagate host I/O errno on marker and EOM writes]
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/scsi-tape.c | 71 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/hw/scsi/scsi-tape.c b/hw/scsi/scsi-tape.c
index 9f22f4a372..8a854229f8 100644
--- a/hw/scsi/scsi-tape.c
+++ b/hw/scsi/scsi-tape.c
@@ -363,6 +363,30 @@ static int scsi_tape_write_record(SCSITapeState *s, const uint8_t *data,
     return 0;
 }
 
+static int scsi_tape_write_marker(SCSITapeState *s, uint32_t marker)
+{
+    uint8_t word[4];
+    int ret;
+
+    /* The marker, and the end-of-medium word behind it */
+    ret = scsi_tape_grow(s, s->pos + 8);
+    if (ret < 0) {
+        return ret;
+    }
+    stl_le_p(word, marker);
+    ret = blk_pwrite(s->qdev.conf.blk, s->pos, 4, word, 0);
+    if (ret < 0) {
+        return ret;
+    }
+    if (marker == TAP_TAPEMARK) {
+        scsi_tape_skip_filemark(s);
+    } else {
+        scsi_tape_skip_gap(s);
+    }
+    scsi_tape_note_extent(s, s->pos);
+    return 0;
+}
+
 /*
  * Mark end of data after a write, without moving.  Like on a real tape,
  * anything that was recorded beyond the write position is no longer
@@ -883,6 +907,49 @@ static void scsi_tape_write6(SCSITapeReq *r)
     }
 }
 
+static void scsi_tape_write_filemarks(SCSITapeReq *r, uint8_t *cdb)
+{
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
+    uint32_t count = ldl_be_p(&cdb[1]) & 0xffffff;
+    uint32_t i;
+    int ret = 0;
+    int end_ret;
+
+    if (count == 0) {
+        /*
+         * Writing zero filemarks only flushes buffered data.  That is
+         * not an error on a write-protected medium either.
+         */
+        scsi_tape_sync_to_record_boundary(s);
+        return;
+    }
+    if (!blk_is_writable(s->qdev.conf.blk)) {
+        scsi_tape_check_condition(r, SENSE_CODE(WRITE_PROTECTED));
+        return;
+    }
+    scsi_tape_sync_to_record_boundary(s);
+    for (i = 0; i < count; i++) {
+        ret = scsi_tape_write_marker(s, TAP_TAPEMARK);
+        if (ret < 0) {
+            break;
+        }
+    }
+    end_ret = scsi_tape_mark_end(s);
+    if (ret < 0) {
+        if (ret == -ENOSPC) {
+            scsi_tape_check_condition_info(r, scsi_tape_sense_overflow,
+                                           SENSE_EOM, count - i);
+        } else {
+            scsi_tape_check_condition(r, SENSE_CODE(IO_ERROR));
+        }
+    } else if (end_ret < 0) {
+        scsi_tape_check_condition(r, SENSE_CODE(IO_ERROR));
+    } else if (scsi_tape_early_warning(s)) {
+        scsi_tape_check_condition_info(r, scsi_tape_sense_early_warning,
+                                       SENSE_EOM, 0);
+    }
+}
+
 static int scsi_tape_emulate_inquiry(SCSITapeReq *r, uint8_t *outbuf)
 {
     SCSITapeState *s = SCSI_TAPE(r->req.dev);
@@ -1023,6 +1090,10 @@ static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
         r->awaiting_data_out = true;
         return -(int32_t)req->cmd.xfer;
 
+    case WRITE_FILEMARKS:
+        scsi_tape_write_filemarks(r, buf);
+        break;
+
     default:
         scsi_tape_check_condition(r, SENSE_CODE(INVALID_OPCODE));
         break;
-- 
2.56.1


