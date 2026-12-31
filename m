Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA598606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BSn9QWTO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=D/HEXWR3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjO8S-0002ZX-M5; Thu, 31 Dec 2026 16:56:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8R-0002Yy-4B
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:35 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8P-0004Ni-KN
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798754193;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=TPBdbWhRH+ndA7WfjTIrEZ1e2jC4NB4OMmjiegGEePI=;
 b=BSn9QWTOqWsvKt2Lph6OJwQ9r3wOAjBhn9X5jUvPxQAHJ8FYMOZNJ4I2IdDeZlxyzbV4ON
 1r+9XElfFQK8WaAMar/Ol/wkZFwHaxZlOESQ+Qo/iaby/ZtBk2mXZI0RH2PR2Ch23CRQsw
 2iy/4w2EfSr4fx/EUpULjQoOD8BuY1A=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-120-yA9AgP-NOg2355rHlsXEzw-1; Thu, 31 Dec 2026 21:56:30 +0000
X-MC-Unique: yA9AgP-NOg2355rHlsXEzw-1
X-Mimecast-MFC-AGG-ID: yA9AgP-NOg2355rHlsXEzw_1798754190
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-954738da39bso1134915585a.0
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 13:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798754190; x=1799358990; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TPBdbWhRH+ndA7WfjTIrEZ1e2jC4NB4OMmjiegGEePI=;
 b=D/HEXWR3Z6uknTY5oSkMaltyobvj9KUaplA35GaCEyOG5Rqs8ReGOgNiOmf0bvZ5BA
 I6xwWCO3KhHW75cJ749YTEaa3kuO67fjAsmMhldTRzduVddTBGmr8LFFu98y6OuLnj2Z
 7Fmv1aimF+u32We+manp6KMyCHuiCnT8qpvwWKk83tOZxtrdKr7sXze6hc2oVrlLA5jQ
 P4aeX+jNt+S6Wv2J+agzNJ39R+y6ZzL1cV55vWwQo4PnEieXmwXkyWpxNw3f5o0algLn
 XeybNvI5gQN+6JWrLYldFGG3l3OCMRAjdHgb7jhjEBX7IUxVDHi0MZV8peJuX6z0sfiz
 u7ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798754190; x=1799358990;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TPBdbWhRH+ndA7WfjTIrEZ1e2jC4NB4OMmjiegGEePI=;
 b=ma/WZtc79Td9CGxc35w6yp/DkfEWtj75Nmm2WeuDX31Em8uQ6Ssup3l/6e3HfdT9rP
 Pld8u2AxyojIzRf/4HsCFiD8nCDwDB82r6+Efmh/2wXy6Xe9eLNh9hBb8w+97WX6sgoq
 l8dykyIKBXtiRy8xDeo8tyBV5isYu3SZ74Ij0kwc4P00TpkKUGVcXgyEA7kigmXxgO7e
 ikblgf1ij0pbeJl2c9tqIAS7ucugEM9QgKpPkEg+BLu8B5vc0HfEO2GqRRaA8ft1dOAm
 DsXvn978ulGnKKrC7CN0yyGyEsdr8HTLBPpBHfzT2YJZvaLvBtxR1mi1MvgyD4/cDKYw
 vlhA==
X-Gm-Message-State: AB4q+uGvpsG3jmczXyFkTK98MWCWTAa860T+D2FiNqhsflFzd8dwWhlj
 rDaGdGtb/H30e/qDQe/TzglfvymPa6Kz6/joBEaZTeaPXo/53VZpjKF4tbnfKR3Nhg2gfCipnKR
 75pYB05GmKA10G/kKJV0Srk/5NKFygbpLOIcQyRV6jlymPZABKHcXmbe7VHmHCdgc0LyskmaKtF
 MhqK38OR0iq+Q7bWkuj37weccuJ1lvefVSorOUYg==
X-Gm-Gg: AZFdTZcdnYuYLRBK62y3QKf9iT42xKa669Zn4OdUuKI/DKfWO6lzgz/QKhxaV236ZWc
 eAcvi7AxbtuDvlHFze8hPNMfwa9GBeFXbTzhSHKNUuMo1R13EuGDmTNmuzyBQT796EMoNJUIMiA
 dfnhkWGN2ZH0IYa3BuBiO+5j20b7iqFKwFFjpTKhKqb+PDd8ytbFEBeJdz+Sae5/W64eFvIyg3R
 nRYfmrelJfgEkEtm5EnMYIh2yAhPuqN4FK4C3a5Lia4HFPgdqdZ54rQk+gTd+E5zL8ftCtBoK86
 Z2qkfQ0bbW196kJ7lVcwhlIJ9gzyxhMPfKGfMMQd3fOuMDsaartuB/Q1Scpl4/XCJEO67FKQu4i
 DBqXATkTm3Wjn2wARRdCOtm2m0Sp32/o1ft0Vyxxu21/HMcjo1gLJUF8=
X-Received: by 2002:a05:620a:7009:b0:94a:99ad:e5b9 with SMTP id
 af79cd13be357-9562c002b8cmr5138809085a.24.1798754190039; 
 Thu, 31 Dec 2026 13:56:30 -0800 (PST)
X-Received: by 2002:a05:620a:7009:b0:94a:99ad:e5b9 with SMTP id
 af79cd13be357-9562c002b8cmr5138806885a.24.1798754189543; 
 Thu, 31 Dec 2026 13:56:29 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951df42b27csm2868320885a.20.2026.12.31.13.56.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:56:29 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Eric Auger <eric.auger@redhat.com>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com,
 Gavin Shan <gshan@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 "Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH v3 4/9] pcie/aer: Remove the usage of VMSTATE_VALIDATE()
Date: Thu, 31 Dec 2026 16:56:15 -0500
Message-ID: <20261231215620.2067480-5-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231215620.2067480-1-peterx@redhat.com>
References: <20261231215620.2067480-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Paving way removing it.  We can replace it with a post_load_errp() instead.
Tested with migration with "-device ioh3420,id=rp0" against pre-patch,
which means migration compatibility is unaffected.

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Signed-off-by: Peter Xu <peterx@redhat.com>
---
 hw/pci/pcie_aer.c | 40 +++++++++++++++++++++++++++++++++++-----
 1 file changed, 35 insertions(+), 5 deletions(-)

diff --git a/hw/pci/pcie_aer.c b/hw/pci/pcie_aer.c
index 43b14c1f22..87248556d4 100644
--- a/hw/pci/pcie_aer.c
+++ b/hw/pci/pcie_aer.c
@@ -807,21 +807,51 @@ static const VMStateDescription vmstate_pcie_aer_err = {
     }
 };
 
-static bool pcie_aer_state_log_num_valid(void *opaque, int version_id)
-{
-    PCIEAERLog *s = opaque;
+typedef struct {
+    uint16_t v;
+} tmp_u16;
 
+static bool pcie_aer_state_log_num_valid(PCIEAERLog *s)
+{
     return s->log_num <= s->log_max;
 }
 
+static bool pcie_aer_state_log_num_post_load(void *opaque, int version,
+                                             Error **errp)
+{
+    PCIEAERLog *s = container_of(opaque, PCIEAERLog, log_num);
+
+    if (!pcie_aer_state_log_num_valid(s)) {
+        error_setg(errp, "PCIe AER log num too big: log_num > log_max");
+        return false;
+    }
+
+    return true;
+}
+
+static const VMStateDescription vmstate_pcie_aer_log_num = {
+    .name = "PCIE_AER_ERROR_LOG/NUM",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .post_load_errp = pcie_aer_state_log_num_post_load,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT16(v, tmp_u16),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 const VMStateDescription vmstate_pcie_aer_log = {
     .name = "PCIE_AER_ERROR_LOG",
     .version_id = 1,
     .minimum_version_id = 1,
     .fields = (const VMStateField[]) {
-        VMSTATE_UINT16(log_num, PCIEAERLog),
+        /*
+         * Only to use STRUCT for a post_load_errp().  New code should try
+         * to use something look better, e.g. subsections in order.
+         */
+        VMSTATE_STRUCT(log_num, PCIEAERLog, 1,
+                       vmstate_pcie_aer_log_num, uint16_t),
         VMSTATE_UINT16_EQUAL(log_max, PCIEAERLog),
-        VMSTATE_VALIDATE("log_num <= log_max", pcie_aer_state_log_num_valid),
         VMSTATE_STRUCT_VARRAY_POINTER_UINT16(log, PCIEAERLog, log_num,
                               vmstate_pcie_aer_err, PCIEAERErr),
         VMSTATE_END_OF_LIST()
-- 
2.56.0


