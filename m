Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0A4606A684
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 12:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=code406.com header.i=@code406.com header.a=rsa-sha256 header.s=google header.b=DuzBcG0p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjy36-0002R4-Vl; Sat, 02 Jan 2027 07:17:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <josh@code406.com>) id 1xjtns-0003pX-W3
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:45:42 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <josh@code406.com>) id 1xjtnr-0002ED-0q
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:45:28 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38a456f1491so987603eec.1
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 23:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=code406.com; s=google; t=1798875925; x=1799480725; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=q/dcLPlDVtaUqdhk2wB4tfm7+Unp4qzhKGHHKtBk2L8=;
 b=DuzBcG0prSHEp/TD5X83rKforNsAJhkQ122A+AHqElKBuzbVDg6c9qNmNcp8d7h8lg
 AOUs9ou8N0jN0+RLQNYFPYnvM9KH/dI4DTYZKYdrlkzcvzkHR7OzYu5/Pi2Rln8bwsas
 P/r9GwLBk6pjLAUxNJONg//kmrAziVR4+QS3E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798875925; x=1799480725;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q/dcLPlDVtaUqdhk2wB4tfm7+Unp4qzhKGHHKtBk2L8=;
 b=e71Sft9uWc0J6fGrISG3sNFhyKpiIj9SAnnXe5H3tZWhj2NIHNTpIJ058yzgqVOkgM
 NSLV5qrvaPtnMGKXtcZ4W8P+4ViNTtzetewmuA2YbO774dW1QA2980kV69ZYVsr86UOJ
 SIDi5tJfiMTTALLAU8CQgXwXMp/K6SFwhr+uS3SBTMOfFTvozLAXvaXUYYy6UFJ7Pcv5
 ro1xAq1qlA+FjN31LU48aOdGecYSO5pNWeNiwoZm4/F+9um/4aBEdw0KIuhadKmlqnEI
 nVfKNJ9hlDvICTikITegemorLSRjwV7H27j6hApHy51qu8an8PdMAYZtgLib699XSHeI
 PiJg==
X-Gm-Message-State: AB4q+uEvFjvLrSNN6ITPWm9qnfOs62P5lDpGhaEMQ09OVerhujNOs1ta
 MmLl9cVYnCwvOhpZGWS6RXwPFGwsIwpWMraEj9AD7eMCQOn/cB881IBupjgVXKM+IlzAjl/sPx7
 SxMlD4g==
X-Gm-Gg: AZFdTZcx2TwDwZC1CeEK/+dEl4CXmRBtkpHMdC0SPEgRCKBAorfBEhZSU00288xWHlL
 /wxaVHyLeYiAiePChLSD2S4hSMBdamU+GwuXxrsLwnZikaIjRj5KO20Ab4UX1t4z1r+2xxxqvKT
 ipC13mmv8AJQbx1ND5yR3CghETjfuKokMVoD88iM6/er1QumVmoisj7NWRjv5AKPEbecb3asUjM
 g8E3es0VhMP9tFHOJuAsqEwHpuXyWkmDS+z7vWnqh1E/gdVMzc68OzHKLJijVepq3UZXEvNQ1Xy
 yt2KoKmQR/9TJWqQVoIneK0zDlosMpMr127OXJKLhgrkg51dTPVSIgt+8gWiB5c+K9azpnZHtFm
 pHiPyqDmvk04w9d3UD7edI70gDuw0/+w0xXzZELuo3QbXe5l7SV2ItAxW9kHTUACxPqL1Iiqzf6
 wqqTZsCWjQkp/2thB/gPld58sq7dNc9r4ct9AqRk4yMHFs+dwP5yNhi6gNfVwn/CBgF1JH3Qu9d
 S/vhU+HS1i0BuY9akUacA8xuc8RnToawoK4H1muAWemoRpFoNM6l6rtn+lLso0d0tzhzpJKQ6PY
 xhXwj6rJPp+3odQyuk8oojHVgGiihF7ry6OqWDWfQzLurL5WS6jCggTWu0igHDYe0oK82O8w3y5
 aAzitbfjMI5YhXUOgaiwmZWeIVWxabQwoZFD4GOtibR2+xXyuEUjC4QGP
X-Received: by 2002:a05:7300:a14b:b0:387:6345:48b0 with SMTP id
 5a478bee46e88-38b27839a19mr52646075eec.31.1798875924929; 
 Fri, 01 Jan 2027 23:45:24 -0800 (PST)
Received: from rasputin.. ([2600:6c4e:640:100:146:1b02:f219:677c])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18c351sm118143699c88.3.2027.01.01.23.45.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 23:45:24 -0800 (PST)
From: Josh Snyder <josh@code406.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>,
 Josh Snyder <josh@code406.com>
Subject: [PATCH 0/2] aio-posix: fix lost main loop wakeup
Date: Fri,  1 Jan 2027 23:43:52 -0800
Message-ID: <20270102074355.59512-1-josh@code406.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=josh@code406.com; helo=mail-dy1-x1331.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 TVD_FROM_1=0.999 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 02 Jan 2027 07:17:26 -0500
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,TVD_FROM_1,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I found this bug while validating a small refactor in my hypervisor. It
caused boot hangs under contention. The specific combination was OVMF
guest + TPM emulator + pflash, with qemu itself running KVM in a KVM
guest.

The bug seems to have been introduced in ded29e64c6f3 ("aio-posix:
integrate fdmon into glib event loop"). It does not appear in 10.1, but
affects every release since. An LD_PRELOADed stand-in for io_uring
displays the same behavior. Patch 0002 adds a test that demonstrates the
issue, and passes with the fix.

An LLM did nearly all of the finding, and as a result (sadly) I can't
claim full knowledge of this code path. I can say that I'm confident
that the bug exists, and that it goes away with this (LLM-written)
patch.

I did not write the commit messages myself. The exemption below probably
doesn't apply, since the LLM was not "specialized" for defect detection: it
just wrote a script to test code I was already planning to ship.

> An exception is made for defects detected by specialized tooling,
> including fuzzers and LLM-assisted defect detection. ...including the
> verbatim tool output in the issue description is explicitly allowed.

Feel free to throw away this patch and write your own.

Thanks,
Josh Snyder


----------------------

Josh Snyder (2):
  aio-posix: submit re-armed fd monitors at the end of aio_poll()
  tests/unit: check that aio_poll() in another thread loses no wakeup

 tests/unit/meson.build            |  1 +
 tests/unit/test-aio-lost-wakeup.c | 65 +++++++++++++++++++++++++++++++
 util/aio-posix.c                  | 15 +++++++
 3 files changed, 81 insertions(+)
 create mode 100644 tests/unit/test-aio-lost-wakeup.c

-- 
2.43.0


