Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861C7606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NDJSp5ao
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjfC-0007rx-NS; Fri, 01 Jan 2027 15:55:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfA-0007qx-PY
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjf9-0005If-1N
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836946;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=SK5Cc8Xy0EX1zodXBsDgRgUwiPgANf5Scr00K421+Fo=;
 b=NDJSp5aooF8Rbw/Ya5ZQ8cRoI0x/wIFNsXrZhC3dbaZw1qxIXi943Wi9rcctM4qpHBeci9
 C7co9RthlxzAjoLabHUXLUWePeqt9WqxAJKslDm7xmb9bV7wkWBgw5FeFU6tSvPZygJnMm
 ZYVmTIUvxWtAjxlr7maaqWOWSLmMULc=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-520-ad8ghfgYOE6Q7QOimHld_w-1; Fri,
 1 Jan 2027 20:55:44 +0000
X-MC-Unique: ad8ghfgYOE6Q7QOimHld_w-1
X-Mimecast-MFC-AGG-ID: ad8ghfgYOE6Q7QOimHld_w_1798836943
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4F78419560BC; Fri,  1 Jan 2027 20:55:43 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 65F221956088; Fri,  1 Jan 2027 20:55:42 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: Zheng Shuhao <viennaoffh@gmail.com>
Subject: [PULL 14/29] hw/audio/sb16: validate restored mixer register index
Date: Fri,  1 Jan 2027 21:54:58 +0100
Message-ID: <20270101205514.2322866-15-pbonzini@redhat.com>
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
References: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zheng Shuhao <viennaoffh@gmail.com>

The SB16 VMState restores mixer_nreg as a raw INT32. Its normal guest
interface is a one-byte mixer index register, so valid values are 0..255,
matching mixer_regs[256].

A malformed incoming migration stream can restore a negative or larger
value. mixer_read() and mixer_write_datab() then index mixer_regs without
checking the restored value, resulting in an out-of-bounds access.

Validate the restored value in sb16_post_load() and reject the state before
the device resumes. The change does not alter the VMState layout or version.

Testing:
- x86_64 ASan/UBSan build
- tests/qtest/fuzz-sb16-test: 3/3 passed
- focused qtest migration check: mixer_nreg=256 is rejected by
  sb16_post_load(), while a valid migration completes and inb 0x225
  returns 0xff

Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>

Link: https://lore.kernel.org/r/179878601559.17948.6455565648902895557@viennaoffh.gmail.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 hw/audio/sb16.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/hw/audio/sb16.c b/hw/audio/sb16.c
index 1838d3ef7bd..f7b3d79b4ca 100644
--- a/hw/audio/sb16.c
+++ b/hw/audio/sb16.c
@@ -1293,6 +1293,10 @@ static int sb16_post_load (void *opaque, int version_id)
     if (s->out_data_len < 0 || s->out_data_len > (int)sizeof(s->out_data)) {
         return -1;
     }
+    if (s->mixer_nreg < 0 ||
+        s->mixer_nreg >= (int)ARRAY_SIZE(s->mixer_regs)) {
+        return -1;
+    }
     if (s->voice) {
         audio_be_close_out(s->audio_be, s->voice);
         s->voice = NULL;
-- 
2.98.0



