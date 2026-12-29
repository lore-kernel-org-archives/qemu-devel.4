Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA00606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DjhVgkRy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiZLC-0003AW-Dh; Tue, 29 Dec 2026 10:42:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xiZKx-00037k-8e
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:42:09 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xiZKv-0001Cv-DX
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:42:06 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38ab8092b33so9771876eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 07:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798558923; x=1799163723; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kERW9p3woSMZZDnIcthTVQgSSPl6x+li+rDfu6GgPI8=;
 b=DjhVgkRy0iyjMM0XEPZA8q3XgR6pQj0qog2Mtf40JlZ673xEMIHxGMroOilKN9OAU7
 QlJ6cotgV9XGRlE58rMreYJbmSfwteXZPJmTb+HVZm9qTXPmCEOliiN5C7uys5NaTMH/
 1J0+OwlsLv7pMLG3TVchAi6tCGRIOSTzWU9F8KcCGRIYX3KO8ewkSIcnyaGKixiN0Z0o
 cuXAIvKU7pp9BHSpwmVaUqHr0NgYwywyHwFNO1v4FnzFmUdMALv2ZE9hoyYPpcpRZxtf
 stoV1wGLPBeFLzPVOQxMFikJP1gIuhEAePcmC5fbQuSMdjOKXyr1rBJ4vY3KxCQfU1GA
 flYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798558923; x=1799163723;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kERW9p3woSMZZDnIcthTVQgSSPl6x+li+rDfu6GgPI8=;
 b=0J49MWwp55znRNWB1npDuapbHIRJEnkPVKj+AQSXkYXcgTZt0oJ9cZxVqnB1onT2w9
 cPIwtExi1Gp4/Bh61S5WpFXyOECCZC00eZ3LQ+cZuYXZ1ELvy9Z5HJzrjBpIvYLDrCdL
 LYoDTXsCHFDxmZ6l2e5jGeYn2XGaiaKGfPPbEe3i9elhDtcifFKam6Qm7bcGsiUAS9/Y
 bSaDkyArMes8JLqr1GiehUNKrgLGZrggfAVzThYMmPf0yUeicHiqQa2xhNbEvyEzZzB8
 +TsUPk67BPdFvFJI/R32L2JZK2P/E4tA9dxxXWI0OAm1WWqRsnstlXOXfn8DF2Ka8bj8
 0Vzg==
X-Gm-Message-State: AB4q+uE4ekoOCL2s2FfN2a3HvuKVkgH1nhUulaJ7F7No+76aq/ioBL7N
 RxqjdoqoKzg4G9g17kQH6WX0gysbU5FnG4Vx8DlQF6i/z3fX3A2MYCDy
X-Gm-Gg: AZFdTZdJls/TmIMdtAD7gA6UtOrxE/S1p+wA3QNBvEZqv62cOrsGubw5txZlbLcG4WC
 JjR9yFFXSKxHk+0WLkE8ULnazLmdsUqxvsbtko5m4BhQBp8vWKqtYjVXRyG7tDi0XZy8LnDZnrT
 4QP0uwVLIycnve+H24q/5fVgA7zf1SuwuY7nJz0OoudtBtSiZDFTjdKfTTHJhJgN8ufl5EOhmY2
 G6yvCIfWCF64fK13sH2Pdxg9VY5a+8qf34LkKNYsNpbSWnkmgCw1/H7xU6aQMhkDfr1at99r36a
 yDBbXLfl0azj8Y17ZOyB8pCBkVEof0xNaDlFCQ+h5zriiUN065I09fj7a9X89+evsMS1jlCLAu3
 e4L45+EXrcSFZrK/RaY/RxbVw6VrieQ1WfOtBJJTPrJ0C6Jb7wFx+e+d9CO3FX2BDXYqUE6s7NI
 6dch0PFk8EhtkQBgOdrntZHTifMXeuvMyl6WufKRQQrCbRvPeChkzdElM3G0r5zVHSYpFqpeAZL
 NUtITb9qzyJc4EGsBdkbZXADsFqgYe2+Kur146ek48lNlw/YF6nloINY/VHXHonkcRLsSU3l+Uc
 Bg6LPvik37Hxm4NwxZTjT8t9QEYPwVQWx25h4XZutUqU4Msk9RQ4lww7w10L01tavj/Ks9ptOkY
 Via4jui/0outOvo2t1b/eGpiHLzAt6GIEbhYWs+UsNTOLM2vh844QryVeZrvi7hjkgn3srQ==
X-Received: by 2002:a05:7300:2149:b0:386:b070:6f1c with SMTP id
 5a478bee46e88-38b278e4026mr37997341eec.21.1798558923414; 
 Tue, 29 Dec 2026 07:42:03 -0800 (PST)
Received: from t14.dsi.edu.net ([106.51.251.74])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm78479683eec.15.2026.12.29.07.41.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:42:02 -0800 (PST)
From: ahhyoushh <iush.wrk@gmail.com>
To: alex.bennee@linaro.org
Cc: qemu-devel@nongnu.org, mjt@tls.msk.ru, takano32@gmail.com, deller@gmx.de,
 pbonzini@redhat.com, marcandre.lureau@redhat.com, berrange@redhat.com,
 pierrick.bouvier@oss.qualcomm.com
Subject: Re: [RFC PATCH] tests/tcg: restore sparc64-linux-user tests
Date: Tue, 29 Dec 2026 21:10:11 +0530
Message-ID: <20261229154011.1241016-1-iush.wrk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229144328.3024415-1-alex.bennee@linaro.org>
References: <20261229144328.3024415-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=iush.wrk@gmail.com; helo=mail-dy1-x132b.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alex,

Patch 2/2 of my FNADD/FNHADD series [1] adds the same SPARC64 cross-compiler options and Meson registration. The changes outside tests/tcg/sparc64/ are identical apart from the MAINTAINERS entry.

Could you take a look at how I’ve registered the FNADD and FNHADD tests in tests/tcg/sparc64/meson.build to avoid conflicts when merging?

[1] https://lore-kernel.gnuweeb.org/qemu-devel/20261224085907.3257824-3-iush.wrk@gmail.com/

Thanks,
Ayush

