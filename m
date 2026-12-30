Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97469606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5GUpPqd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinVv-0001Nf-1P; Wed, 30 Dec 2026 01:50:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVu-0001NU-0g
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:22 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVs-0001qr-0a
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:50:21 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f717c96531so41667415ad.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613418; x=1799218218; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+ymhDBflnQOKXzPE1n1n1qs0FQRKyDc+xcLYz+ZVBuM=;
 b=V5GUpPqdg/Zt1REFKPaANu9Gn0G8QYTasRdLhMV0sChJ3RUy2RL8A4Yl8R9gLDuV3Y
 95LYML7Ax3BFTBsa/8NW03C38BxrQbA9Y3pAja/aRoED2n1nk+eeNkGv/xyGLY6YGY8i
 yDkiXqazxcRvUEE4d+/0NDV2diy8Q4Kx9N58hfWYB1DBVV0HWhvhX145vHlrbIBgeEq2
 oMQzSIG7zauqc4XS6Uzo725gAPaFhhUAvrvDUCrw6OZV5pvVuPjQq6FMGQsSp2tA0fAu
 YeG4foeMYQEFg/RMvmd2a9IhokiIda3gCCTs9w6ILu5uuQbQrFHhT9m+h3qsUn3/ZuL1
 dlIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613418; x=1799218218;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+ymhDBflnQOKXzPE1n1n1qs0FQRKyDc+xcLYz+ZVBuM=;
 b=x9NTiL+q0svncBx17GZBTiokOyjOMuD/NPtFrOgQM24JghI8cK/jx0K2/A4DsOJJyP
 nE//fYGEHUWXeb3cye2Vi4qr7a1s9gmd6PEpw+/OosZecro2OiitMrrv4ooWFZ2klvtK
 g26KeO6iuw8QSk4GnLQ8SJEwTBvB1na0zMYvSFJaowudfb1oFdEwlW0XdQlL857C0CGw
 ZqNso6gZjgyykU9iUN7QZOa6rTRFcLcIaDKGXI3Dlk4D57th8uloCa0walpjHqQh3Y4g
 53EwMFXQNQSkSvT1zWf/m023NEWhC/QsJDF3SsMNhmmBhYsuHQ2ChVkGvXbBsiDG3C80
 l+uw==
X-Gm-Message-State: AB4q+uHl42wt8qcAmrJOpx+SQ+itGuTuKa2l68jzqk0+EUYlBX6fCy2s
 Dp4U4Rye0LUaHeXjYccmKou2S6zz90MMFpCjDKDREy+uR/1YqnPphTfmhXykMh1iA/w=
X-Gm-Gg: AZFdTZeEn899troH1oAaohSbvBnnUwFB4WTl93FUIDMJ0+cDhjFuJsvHXVCIUn7w40j
 8L39fyt+cvQQV/3i5RUVVAW8OjXQAuCUA2HjFMaBVROFF7dQwelUDSC1cUVmN+FGPj/1Rr1yJ4R
 4W6R8fkEyvDzqlhpUo3UkQg7Jt91ZRawm2nJB4QDLGv2u14FBf2WVJHsK7MD4NQDK6heznMQUIg
 75iOK8ov21Xy0OjDyDvrVrlJQMGcHD9ClE4zmEHMdbS3KhxmI1mr3TUMAsU3zHfvey7pzG4dsmF
 pHysEsFJYxHY8TMlSdWhvwaW+0AIQi9WUPtD1rX4wNULs1SKuwuMgRsb5R0IQ7TWqnSLiDuuWZX
 dIbur/16QqC74AsNYqH2IZSIjt2Vjdy7nC8ZURiAxr/OacDWWxR6HqITClEpULNKDXA6p583e3k
 SzcaA6mbo6hJxRvn/C1qIS/CW/dYJczkoPa7bS/kbXDwj1rY38dFQuksz4TYKH3dRvAcqJG71in
 +S6bDSVnMv/aQ3OBa1bZ7TH3WM/rzECDapTvKPR90b0MPuHLIfxahVLSde9Mew2bDhy186tY3UX
 7F4n5H3llMxTsFCBA96T12mtTm/upoOXSlObCgh4xSrlLgGmGOemcKBBI8zQPRurj+RtiyAL0x6
 DMCLuO+Gj
X-Received: by 2002:a17:903:1a4e:b0:2f5:4756:5aa8 with SMTP id
 d9443c01a7336-2f77210f67bmr181360955ad.23.1798613418488; 
 Tue, 29 Dec 2026 22:50:18 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.50.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:50:18 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 12/17] hw/scsi/scsi-tape: implement READ POSITION and
 LOCATE(10)
Date: Wed, 30 Dec 2026 12:17:49 +0530
Message-ID: <bced0abf6862de6bef205a51ea4e947ef70845bd.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x629.google.com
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

Track the logical object number across data records, filemarks,
rewinds, and reverse SPACE operations, and implement short-form
READ POSITION (including BOP and BPU reporting) and LOCATE(10) in
partition 0.

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: code
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/scsi-tape.c | 86 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/hw/scsi/scsi-tape.c b/hw/scsi/scsi-tape.c
index 180a3dfa55..729a51a545 100644
--- a/hw/scsi/scsi-tape.c
+++ b/hw/scsi/scsi-tape.c
@@ -81,6 +81,13 @@ struct SCSITapeState {
      */
     uint32_t rec_consumed;
 
+    /*
+     * Logical object number of the record at @pos: the count of data
+     * records and filemarks between BOP and @pos.  This is the block
+     * address of READ POSITION and LOCATE.
+     */
+    uint64_t lobj;
+
     /* Block length used for fixed-mode transfers ("block-size"). */
     uint32_t block_size;
     /* Report EOM at every end of data ("eom-at-eod"). */
@@ -239,11 +246,13 @@ static uint64_t scsi_tape_record_size(uint32_t data_len)
 static void scsi_tape_skip_data(SCSITapeState *s, uint32_t data_len)
 {
     s->pos += scsi_tape_record_size(data_len);
+    s->lobj++;
 }
 
 static void scsi_tape_skip_filemark(SCSITapeState *s)
 {
     s->pos += 4;
+    s->lobj++;
 }
 
 static void scsi_tape_skip_gap(SCSITapeState *s)
@@ -255,6 +264,7 @@ static void scsi_tape_rewind(SCSITapeState *s)
 {
     s->pos = 0;
     s->rec_consumed = 0;
+    s->lobj = 0;
 }
 
 /*
@@ -588,6 +598,7 @@ static void scsi_tape_space(SCSITapeReq *r, uint8_t *cdb)
         switch (raw) {
         case TAP_TAPEMARK:
             s->pos -= 4;
+            s->lobj--;
             if (code == 1) {
                 done--;
             } else {
@@ -608,6 +619,7 @@ static void scsi_tape_space(SCSITapeReq *r, uint8_t *cdb)
                 break;
             }
             s->pos -= size;
+            s->lobj--;
             if (code == 0) {
                 done--;
             }
@@ -851,6 +863,72 @@ static int scsi_tape_read6(SCSITapeReq *r, uint8_t *cdb)
     return scsi_tape_read6_variable(r, xfer, sili);
 }
 
+/*
+ * READ POSITION, short form.  Logical and device-specific block
+ * addresses (BT) are the same here: the logical object number.  In the
+ * middle of a record (after a fixed-mode read with "join-records") there
+ * is no such number and the position is reported as unknown (BPU).
+ */
+static int scsi_tape_read_position(SCSITapeReq *r, uint8_t *outbuf)
+{
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
+    uint8_t form = r->req.cmd.buf[1] & 0x1f;
+
+    if (form != 0x00 && form != 0x01) {
+        scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
+        return -1;
+    }
+
+    memset(outbuf, 0, 20);
+    if (s->rec_consumed || s->lobj > UINT32_MAX) {
+        outbuf[0] = 0x04;                   /* BPU */
+    } else {
+        outbuf[0] = s->lobj == 0 ? 0x80 : 0; /* BOP */
+        stl_be_p(&outbuf[4], s->lobj);      /* first block location */
+        stl_be_p(&outbuf[8], s->lobj);      /* last block location */
+    }
+    return 20;
+}
+
+/* LOCATE(10) to a logical object number, in the only partition. */
+static void scsi_tape_locate(SCSITapeReq *r, uint8_t *cdb)
+{
+    SCSITapeState *s = SCSI_TAPE(r->req.dev);
+    uint64_t target = ldl_be_p(&cdb[3]);
+
+    if ((cdb[1] & 0x02) && cdb[8] != 0) {
+        /* CP: change to a partition other than 0 */
+        scsi_tape_check_condition(r, SENSE_CODE(INVALID_FIELD));
+        return;
+    }
+
+    scsi_tape_sync_to_record_boundary(s);
+    if (target < s->lobj) {
+        scsi_tape_rewind(s);
+    }
+    while (s->lobj < target) {
+        uint32_t len = 0;
+
+        switch (scsi_tape_peek_record(s, &len)) {
+        case TAP_REC_DATA:
+            scsi_tape_skip_data(s, len);
+            break;
+        case TAP_REC_FILEMARK:
+            scsi_tape_skip_filemark(s);
+            break;
+        case TAP_REC_ERASE_GAP:
+            scsi_tape_skip_gap(s);
+            break;
+        case TAP_REC_END_MEDIUM:
+            scsi_tape_check_condition(r, scsi_tape_sense_eod);
+            return;
+        case TAP_REC_IOERR:
+            scsi_tape_check_condition(r, SENSE_CODE(IO_ERROR));
+            return;
+        }
+    }
+}
+
 /* WRITE(6), called once the data has arrived in r->buf. */
 static void scsi_tape_write6(SCSITapeReq *r)
 {
@@ -1452,6 +1530,14 @@ static int32_t scsi_tape_send_command(SCSIRequest *req, uint8_t *buf)
         buflen = scsi_tape_emulate_log_sense(r, outbuf);
         break;
 
+    case READ_POSITION:
+        buflen = scsi_tape_read_position(r, outbuf);
+        break;
+
+    case LOCATE_10:
+        scsi_tape_locate(r, buf);
+        break;
+
     default:
         scsi_tape_check_condition(r, SENSE_CODE(INVALID_OPCODE));
         break;
-- 
2.56.1


