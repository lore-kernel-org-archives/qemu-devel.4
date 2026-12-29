Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E337606A330
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ib/U5nRn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVlr-00018y-Rp; Tue, 29 Dec 2026 06:53:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlp-00018L-Lc
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:37 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlo-0004Od-6B
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:37 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so11580706eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545215; x=1799150015; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hqaa760+A1M/aTg1aG/6j80vms5hcC4nWsPpW5fromE=;
 b=ib/U5nRnD9RqHJTrJphaej4roZJIhfX2CsllxGqyfSii1Izh6COb/FhnCXL1wsdfQV
 IVWrprqkMIquhffecSB+THQG0rBLyFJGwYlBd5wiCAansUxL4w0gDwHyOAesf56bivwq
 ygJ9i77uZmNnBi6YJh0fOpHk8X/LTVKpVJbvJFh4REk9DnxNR8BaC/2WyqAHRq9uyXOA
 gyJ1zzhHvqZyqtuUymfArroXeeg8jX1MWEqQrfAUq9/+peCrkNXMYKN+FO2VykT7JXw9
 N2GZKpC9AkKQinO2qUgR+rlb1EMpt+bsoL1D2teZNGWieIfhcy++8Fl04TKCna37jT/x
 h79g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545215; x=1799150015;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hqaa760+A1M/aTg1aG/6j80vms5hcC4nWsPpW5fromE=;
 b=1bXkn4aVq3QLMLCEblB7CEcgWwmxP8xkr/gYTGthPZNI8MjUGKOG33Ka4YXstlrbzd
 IE/477pNcGETQKBEwSMArzNusJwpJ0901eXH6zaLMFGNSz8OmdqD686GWhq0Q5J4STmH
 aEJddpZxt48Ip3lWvdoEUbugL3kc8JS/nlJOp2rMuWyncAhO9pGJyqev9oV2Y9OkdRZJ
 w2o4cMIvjqUOmBOS8qv0vM5xi3keJoZEuWIeJ0lVWl0f32AorKuW7pCc945lw55SXMCz
 dX5gGBTa5NrZ3whNmLxHafqv51qx5F3EKbUB5cfPCSVGgb9LOHeTpaFOxIsQ3NJAbhJC
 51NA==
X-Gm-Message-State: AB4q+uF7DOeZ3Ey7RvrTNWcXozm1++XSd6IPdNovlLj1dhN8pkmMekCk
 3f/4HbJCyejagRnCPlLDV/+xyI6B1lDKCk5Y40GBS0+tHhfKvbc0OG4iCbLfRcMZBd9Z4aM8y8t
 xyE7mQ3M=
X-Gm-Gg: AZFdTZdN1CEo6TkOlvo93ZewnfnFx5vB4gBLkMGsLwmX5L4ImJOrnb59S3CHC5cg1iP
 gjRXCB/8dtA+y3EjhSzUulR580KFruyNCUWUtO66G2eLG0Vq/VQf6kD3Q849wa8JchFCabf/iGK
 LgJbOnfQ3jdHEWl/8GqZ5QJr51YJ3uy1z0INMlC014sYwxXYYvwUw1/qinHtwvpTNCuAQvKFsBQ
 TTfjgyb0oEiL5oESgCKdpXch/yMtIk2tr7J09qarRoI1Ad6avcw0fJmEA7Nc6oc2ghlFKE3ATrn
 tYQgVI+M0FVQdJz/2L6vyqjo+L+1l1kkfxsshX2whKZKslf4LsEgPSv2YBUOCxn+Sg34/f/49hG
 JnMZiyWY3MalJ2nGWqA8KY89H3/PHKYMi+epN1Hg8CX7VoAJsNR5nlw/kP6MnfIVm6a313veJFr
 x/ekZmaOTQmWYREnz/3TUPylQ6jaq1LKOHCOwIvjljJVUNsY4yPe4E+gV8Mu00ldwyw1Zy0gMuE
 47MHajYiha+SMlDQMLW91rys5vZzbboK/xLcTnQgn260TwUatvBjwdPQH57XvvzEj6NXGAq8oJO
 64/d+fcgfdvA32ZVaKc2mv48QR1jW+PmnTlVQkm1JJfvWu6lDjtw
X-Received: by 2002:a05:7300:8c15:b0:385:cbc5:7eeb with SMTP id
 5a478bee46e88-38b278b26b2mr35482479eec.15.1798545214624; 
 Tue, 29 Dec 2026 03:53:34 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:34 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PULL 06/36] accel/tcg: Yield round-robin execution when another vCPU
 wakes
Date: Tue, 29 Dec 2026 22:52:43 +1100
Message-ID: <20261229115314.2458236-8-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

An interrupt or inline run_on_cpu callback can wake another CPU
that shares the sender's host thread. End the current slice in
both paths so the target can run promptly.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261119225514.4080-2-philmd@oss.qualcomm.com>
---
 accel/tcg/tcg-accel-ops.c | 3 +++
 cpu-common.c              | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/accel/tcg/tcg-accel-ops.c b/accel/tcg/tcg-accel-ops.c
index 61e0051b53..ec4e3577ea 100644
--- a/accel/tcg/tcg-accel-ops.c
+++ b/accel/tcg/tcg-accel-ops.c
@@ -107,6 +107,9 @@ void tcg_handle_interrupt(CPUState *cpu, int mask)
         qemu_cpu_kick(cpu);
     } else {
         qatomic_set(&cpu->neg.icount_decr.u16.high, -1);
+        if (current_cpu && current_cpu != cpu) {
+            cpu_exit(current_cpu);
+        }
     }
 }
 
diff --git a/cpu-common.c b/cpu-common.c
index adb76b3a78..d518d1f40e 100644
--- a/cpu-common.c
+++ b/cpu-common.c
@@ -148,6 +148,9 @@ void do_run_on_cpu(CPUState *cpu, run_on_cpu_func func, run_on_cpu_data data,
 
     if (qemu_cpu_is_self(cpu)) {
         func(cpu, data);
+        if (current_cpu && current_cpu != cpu) {
+            cpu_exit(current_cpu);
+        }
         return;
     }
 
-- 
2.53.0


