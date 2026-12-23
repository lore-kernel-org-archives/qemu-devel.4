Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AED606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lR9/5pZX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgHTH-0005a6-3D; Wed, 23 Dec 2026 03:13:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3S1ArawkKCvginsljqnxmlttlqj.htrvjrz-ij0jqstslsz.twl@flex--dingelish.bounces.google.com>)
 id 1xgE7b-0005OG-In
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 23:38:41 -0500
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3S1ArawkKCvginsljqnxmlttlqj.htrvjrz-ij0jqstslsz.twl@flex--dingelish.bounces.google.com>)
 id 1xgE7Z-000521-TG
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 23:38:39 -0500
Received: by mail-dy1-x1347.google.com with SMTP id
 5a478bee46e88-33713e5e6daso2013598eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 20:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798000716; x=1798605516; darn=nongnu.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=56P09kZbZOIWL0GdS64WDQUCFheR+XsWODCHa2H8ZAM=;
 b=lR9/5pZXZMUJoDi9/zy/6UZ060vVQtTn4USMjfyve/Ysw1Cm1m1Hpm0oE7tzogiU/s
 H8IM/P9TDlqUYx8jaD9r84X041COB0ZQyCrDcIeojB2hgrJKRT3y8T/m6c6vVhTzYpiu
 rAEStdgjlp8NssJ1pcyRVJMxuIBpREr2F6onhUQok1wBbAxzsDdGisf12EkoGXSX7CYh
 c5wBHvLXmpTFDZtK6TDC84zvcdbHk5pOSVb+I+R8YNxu5k9FLhJY9LHuuBHyrOOUh1a8
 JhfddeIBfU0plrbcVahqoVrGuXMLiRiKFVEH/a5pi03AZllmi8FIqdORfycrLe48/4pE
 JPMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798000716; x=1798605516;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=56P09kZbZOIWL0GdS64WDQUCFheR+XsWODCHa2H8ZAM=;
 b=2tlNPKuaK1rNI3gL/jXCoB6UmkePtX5w0a3R6SnNSeCYPwxLkUUC2mcPZVI0iLAWzG
 aOUpqD67l6MHs+jF5/E+PCBDpBQH587tR++EPqGfoVhUNJnfnoYzUxBr86fo5l7acMLf
 JDbgflAHuQL+SuyW/lnmaw28BGw75soAqluQJXXMdYAp/QwD3Wm5ZoATphF0NZvXiwX/
 cWhIHZhbCUuUJ5oDD+G8j/K5E/+vbJHlyoQ/UzVdphQp2kk6jTtKHAbGgBZ5/h/en4Br
 4YQBQou0O+GjhjbyxYO2J+gYP15AQGTA2b/kYsHq7F11P5uwGw8m4m3Pw0ajY+WZ5hWC
 UDjA==
X-Gm-Message-State: AB4q+uF14We+3NkBDoyB1YD3isP0lfyfQAVmrRA7uU9nNK8fFh+5nJgB
 f/IBT4+QkrsXapmJn9/G+Z6hE+fgYk2gOr/zGTB3XWT7aj2c6K6yf54i+8df42en5che8Px3qII
 xtNzTmjOCIzEEO+tYmWS4epEICTa+TzxaKmlB7WdWHlZkQfjGzFHZ8Xan56mMYZQPeKlNeB7u9b
 wWlvGow/CH8EhnqFiLUEeROOa04G01uq7Y++gz+85u924jYSC7IdU=
X-Received: from dycpr2.prod.google.com ([2002:a05:7301:fd82:b0:389:e4b7:496e])
 (user=dingelish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:3b1a:b0:38d:8e2:1cae with SMTP id
 5a478bee46e88-38d08e2207fmr2179433eec.26.1798000715571; 
 Tue, 22 Dec 2026 20:38:35 -0800 (PST)
Date: Tue, 22 Dec 2026 20:38:24 -0800
In-Reply-To: <20261223043827.2150645-1-dingelish@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261223043827.2150645-1-dingelish@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223043827.2150645-2-dingelish@google.com>
Subject: [PATCH 1/4] hw/i386/microvm: Use guest_phys_bits for PCIe MMIO64 when
 non-zero
From: Yu Ding <dingelish@google.com>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>,
 Sergio Lopez <slp@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>, 
 Zhao Liu <zhao1.liu@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, 
 Tom Lendacky <thomas.lendacky@amd.com>, Michael Roth <michael.roth@amd.com>, 
 Yu Ding <dingelish@google.com>, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1347;
 envelope-from=3S1ArawkKCvginsljqnxmlttlqj.htrvjrz-ij0jqstslsz.twl@flex--dingelish.bounces.google.com;
 helo=mail-dy1-x1347.google.com
X-Spam_score_int: -100
X-Spam_score: -10.1
X-Spam_bar: ----------
X-Spam_report: (-10.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.498,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 23 Dec 2026 03:12:53 -0500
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

microvm_devices_init() places the GPEX 64-bit PCIe MMIO window in the
topmost 25% of the address space derived from first_cpu->phys_bits.

When guest_phys_bits is smaller than phys_bits (for example on hosts
limited to 4-level EPT/NPT, or with guest-phys-bits=48 on a
52-bit host), the window ends up above the highest guest physical
address that KVM can map, so 64-bit BARs assigned from it are
unreachable.

Prefer cpu->guest_phys_bits when it is non-zero and fall back to
cpu->phys_bits otherwise. guest_phys_bits defaults to 0 under TCG,
so the TCG microvm ACPI tables used by bios-tables-test are unchanged.

Fixes: 8c2d9f9a38aa ("microvm/pcie: add 64bit mmio window")
Cc: qemu-stable@nongnu.org
Signed-off-by: Yu Ding <dingelish@google.com>
---
 hw/i386/microvm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/hw/i386/microvm.c b/hw/i386/microvm.c
index 18983a363b..21a1e5e78a 100644
--- a/hw/i386/microvm.c
+++ b/hw/i386/microvm.c
@@ -229,7 +229,10 @@ static void microvm_devices_init(MicrovmMachineState *mms)
 
     if (x86_machine_is_acpi_enabled(x86ms) && mms->pcie == ON_OFF_AUTO_ON) {
         /* use topmost 25% of the address space available */
-        hwaddr phys_size = (hwaddr)1 << X86_CPU(first_cpu)->phys_bits;
+        X86CPU *cpu = X86_CPU(first_cpu);
+        uint32_t phys_bits = cpu->guest_phys_bits ?
+                             cpu->guest_phys_bits : cpu->phys_bits;
+        hwaddr phys_size = (hwaddr)1 << phys_bits;
         if (phys_size > 0x1000000ll) {
             mms->gpex.mmio64.size = phys_size / 4;
             mms->gpex.mmio64.base = phys_size - mms->gpex.mmio64.size;
-- 
2.98.0.rc2.307.g244b56dba8-goog


