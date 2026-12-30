Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2734F606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 12:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrrHoR4R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xisyx-0005gK-NG; Wed, 30 Dec 2026 07:40:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <haoyucheng2000@gmail.com>)
 id 1xio67-0005mA-MS
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 02:27:47 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <haoyucheng2000@gmail.com>)
 id 1xio65-0006Oc-QA
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 02:27:47 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b9c1371301so3206733a91.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 23:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798615664; x=1799220464; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sJCWt+f7wJHPISP6WPCOfSjwUJuGuoBK779ZTK931QY=;
 b=wrrHoR4RZ7qL5JVy1jEHXcppTMthqh2wHhTBEFtUjDQ/8sCBnl/Q1EgIKhFgaLEvhz
 DnLl0tc+MhCbWtAGpBSJq+b8JYcf2bJEYK0LsXy5pXu2fSVcfuWGUwWI+BUzbsuHlD81
 LAFZwwU5HlQG33o70TH/XUOmG53IU+PbP0bkFWT+9pL+AJbP597jyVe4dPKxmiZAFarj
 IZqoB9Q65pHraT8d5xazw25+5F6OQMN47OzBbDgI6CaZWEWtw7VzHgPLowjvZ04Ib4vo
 BNrcQivGZGfs7HqBiWp7SbG5vfzOpb/iPDVpsyVGX1Xxs22fOpx2yE5nxhR+8/Wg5TVX
 nlaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798615664; x=1799220464;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sJCWt+f7wJHPISP6WPCOfSjwUJuGuoBK779ZTK931QY=;
 b=BX4A6G2czyO3DYpCoL15MUWkwmKiY1lM7+iAsA/DI5F0xBK3DnO6NAo1v8vY4nLrm/
 KK+AyixIDu9ngnd27GF7Pz0S3lm1C2fG9hi1qbjPEw07j1pogrkto8xX9bGg8jfmT9wA
 0OH46O192ss9hk+DeTRIvymVlAtXRDSHGxL6yYZ+GuOD6TmZt3O70uBMbCmfv+DSOZEZ
 tHDob3BftUeewjBtwXsc6BgjRVhS0nvEfaXsXm924c4pMVKXX2GIO2Upxrb84+a0J/F4
 9q76nzhmhYBFrf1rYgmikQkeadZLFfNWIDIlxdNcm3UKQCXdCL/LpjYFoB6PT8itAxFs
 uhiA==
X-Gm-Message-State: AB4q+uFV0w9zL8lIOzgj+14OdIe2ZTkkv1QCOouitCazRKsMnycr/3hN
 K3ODa/g+Rj8Y5U5e6SruCvP0vcSYpC9dX/ic1u9t7ACRebInG6KTTHl4xrSA46k8RmWB0sTw
X-Gm-Gg: AZFdTZc0H4bPz1hRjFOVJgtx/w/OFQwTOxVTxZPYPuGRMUmu6jqQtf4cOWOdE879avG
 M7gZmiJe5aLCaMdth2wHnN9Eg9FTZmjcfch2qnumF2Twot5s8NSeFG1geA/stS53dy2z5qph9eb
 3OiY9uOhQR64785X/WEIxlFSePNJRypJQ5RIMx1WKNKZE1R2V25tyymskC5fbJ5HoNqBi8hPzz5
 P/IoAd8M3vYFysydDxatGBP2Z/2N4t/3dbprpe70DIV61SATjcPK7w1szGcBJBgWSibKSqiXRoL
 sfNBIZTc6SW4te+MuUWNLhD+z+rxkwCgp36f5f0+6+VwUmTgIsOQB+cDdKAOLf+rv6a+m9ZHcP6
 YiajOEljv8k6Otf2UwH+9WFEEschKdEk1Rc4PpF1SAzBLSI16fBul7nIx8mSCZF7pjhnvAmXPcL
 LlXXtO6H7Q7QHVeLZp4yUCPNSjlo7ywzpLM8Qa7rgHSNBb7+Ld1HnIPtvQmoEjtCY6cidQFHaq4
 /Rvig+kn1zDDWUNyeeYBDyhZ3yZ2HFerTHRIracZifLyVRIbaJII1734MqX3WrwTwbKfn0DBy+k
 ws5uQ7dseseKqwvKfmAP9B8quilvCOJjyi40NyM1kCt1fM9uoek7sx/BV+1jaAB5aPvT9E763DV
 fGBXJHbPI+GNdSfy8cjK3wy/aKiLplWbzNeNQU5+bJm9i3w==
X-Received: by 2002:a17:90b:588d:b0:3b4:ac3:8af2 with SMTP id
 98e67ed59e1d1-3bbbb5c11f7mr18782870a91.27.1798615663500; 
 Tue, 29 Dec 2026 23:27:43 -0800 (PST)
Received: from localhost.localdomain (n11649145110.netvigator.com.
 [116.49.145.110]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc0099250bsm34332782a91.2.2026.12.29.23.27.41
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 29 Dec 2026 23:27:43 -0800 (PST)
From: Haoyu Cheng <haoyucheng2000@gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Haoyu Cheng <haoyucheng2000@gmail.com>
Subject: [PATCH] Refactor Makefile: restore arch, helper,
 and tool targets information in 'make help'
Date: Wed, 30 Dec 2026 15:27:35 +0800
Message-ID: <20261230072735.35543-1-haoyucheng2000@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=haoyucheng2000@gmail.com; helo=mail-pj1-x102c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 30 Dec 2026 07:40:39 -0500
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After the Meson transition, 'make help' no
longer lists architecture, helper, or tool targets.

Restore these three sections in Makefile using the post-Meson target:
1.  derive system, fuzzer, and user-mode targets from $(TARGET_DIRS)
2. list active helper and tool targets (including subdir paths and qemu-ga)

Verified 'make help' and 'make -n <target>' on macOS (aarch64-softmmu),
on an unconfigured tree, and with overridden TARGET_DIRS/EXESUF/ninja-targets.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/227
AI-used-for: code
Signed-off-by: Haoyu Cheng <haoyucheng2000@gmail.com>
---
 Makefile | 53 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/Makefile b/Makefile
index 9dda1b3c89..b15769323b 100644
--- a/Makefile
+++ b/Makefile
@@ -288,6 +288,45 @@ include $(SRC_PATH)/tests/vm/Makefile.include
 print-help-run = printf "  %-30s - %s\\n" "$1" "$2"
 print-help = @$(call print-help-run,$1,$2)
 
+help-arch-targets = \
+	$(foreach t, $(TARGET_DIRS), \
+	  $(if $(filter %-softmmu, $(t)), \
+	    $(foreach b, $(filter $(patsubst %-softmmu,qemu-system-%$(EXESUF),$(t)), $(ninja-targets)), \
+	      $(call print-help-run,$(b),Build for $(t));) \
+	    $(foreach b, $(filter $(patsubst %-softmmu,qemu-system-%w$(EXESUF),$(t)), $(ninja-targets)), \
+	      $(call print-help-run,$(b),Build for $(t) (Windows GUI));) \
+	    $(foreach b, $(filter $(patsubst %-softmmu,qemu-fuzz-%$(EXESUF),$(t)), $(ninja-targets)), \
+	      $(call print-help-run,$(b),Build fuzzer for $(t));), \
+	    $(foreach b, $(filter $(patsubst %-bsd-user,qemu-%$(EXESUF),$(patsubst %-linux-user,qemu-%$(EXESUF),$(t))), $(ninja-targets)), \
+	      $(call print-help-run,$(b),Build for $(t));)))
+
+help-helper-targets = $(strip \
+	$(foreach t, \
+	  qemu-bridge-helper$(EXESUF) \
+	  qemu-pr-helper$(EXESUF) \
+	  qemu-vmsr-helper$(EXESUF) \
+	  contrib/vhost-user-blk/vhost-user-blk$(EXESUF) \
+	  contrib/vhost-user-bridge/vhost-user-bridge$(EXESUF) \
+	  contrib/vhost-user-gpu/vhost-user-gpu$(EXESUF) \
+	  contrib/vhost-user-input/vhost-user-input$(EXESUF) \
+	  contrib/vhost-user-scsi/vhost-user-scsi$(EXESUF), \
+	  $(filter $(t), $(ninja-targets))))
+
+help-tool-targets = $(strip \
+	$(foreach t, \
+	  qemu-ga \
+	  qemu-keymap$(EXESUF) \
+	  contrib/elf2dmp/elf2dmp$(EXESUF) \
+	  contrib/ivshmem-client/ivshmem-client$(EXESUF) \
+	  contrib/ivshmem-server/ivshmem-server$(EXESUF) \
+	  qemu-nbd$(EXESUF) \
+	  storage-daemon/qemu-storage-daemon$(EXESUF) \
+	  qemu-img$(EXESUF) \
+	  qemu-io$(EXESUF) \
+	  qemu-edid$(EXESUF) \
+	  tools/qemu-vnc/qemu-vnc$(EXESUF), \
+	  $(filter $(t), $(ninja-targets))))
+
 .PHONY: update-linux-vdso
 update-linux-vdso:
 	@for m in $(SRC_PATH)/linux-user/*/Makefile.vdso; do \
@@ -305,6 +344,20 @@ help:
 	$(call print-help,cscope,Generate cscope index)
 	$(call print-help,sparse,Run sparse on the QEMU source)
 	@echo  ''
+	@$(if $(strip $(help-arch-targets)), \
+		echo 'Architecture specific targets:'; \
+		$(help-arch-targets) \
+		echo '')
+	@$(if $(help-helper-targets), \
+		echo 'Helper targets:'; \
+		$(foreach t, $(help-helper-targets), \
+		$(call print-help-run,$(t),Build $(notdir $(t:%$(EXESUF)=%)));) \
+		echo '')
+	@$(if $(help-tool-targets), \
+		echo 'Tools targets:'; \
+		$(foreach t, $(help-tool-targets), \
+		$(call print-help-run,$(t),Build $(notdir $(t:%$(EXESUF)=%)) tool);) \
+		echo '')
 	@echo  'Cleaning targets:'
 	$(call print-help,clean,Remove most generated files but keep the config)
 	$(call print-help,distclean,Remove all generated files)
-- 
2.54.0 (Apple Git-157)


