Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C30A606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=FMfnDE+D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg9iv-00087o-2f; Tue, 22 Dec 2026 18:56:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ig-00085a-Pw
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 18:56:38 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ib-0002g2-GM
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 18:56:36 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-681d7999c8aso1116798d50.2
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 15:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797983792; x=1798588592; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oMrVKMlB6J1Me0gcW8xlFvKIJ/YQJiyTWuDT+cnCrMY=;
 b=FMfnDE+Db+ogcrvg4dh+wJ/klZY3M5gDZSLJmP1i5hz4CNuhpeu46DL7XA9+ZHh57Q
 z4YsPTnHTsqNh7587hXHOe559sTwGuEkMpOxeJGrB5k+wyC6Xsf5RsR4opE7crnAz7Rv
 Zz+en341R4BhADx+PI420ld9I2sTBin54wvnyt+hJ+//byCKUS67fzKac3jf56XhlC/B
 ANSjHMLDNXgHTl8KAMExKSggd49fqsrwOLNiGvvuXhk2rkqLPcES9l1bWhU42rfEzAFM
 cNtXDMMPt75JplU5ht+RjMJoZv8+5W27k0zd1bgvyUWiGx//UGTapuKkrQjuvuoKW234
 Iirw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797983792; x=1798588592;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oMrVKMlB6J1Me0gcW8xlFvKIJ/YQJiyTWuDT+cnCrMY=;
 b=2AlJHXSwmKi+pCCpkXzrmJXUv/lG77JUXnSd1gnbshWnLJIGeLU3UyG9a07zPfdXzJ
 gCYcDK/fYlCzpiYMHmuMLX/gI7pfYSP5fOgvSgyFXOw7Z4efBDiVQkJP6nGOaVsNTZap
 vD4EZ5poo57FQUh47tsPqXwVDqH1gtaybI57XFSxBR0HaxzXi/bBzdyKYul61sb4u++9
 W17qa6mXoNaJrE5MhBAD36ZZums0mRmFFrmRzt0m6RtUaDz8+s7OGeqGvLbgSVCP6aMp
 tkbRCe5wnZQ+V8F18PYjhSuAlgeRPKcIUkZTnKnQtR1SafIjPGfgPVyZiLDyq2rCNfmP
 YQSg==
X-Gm-Message-State: AB4q+uHJ7nWNgFsDujr55BkYZqtwxXf2jDzkAKrEPy20oThlnAlDbwzS
 c+xKJWtkRrqx2CksqK7uZLsEKIXZJzeEtV1xxB9rUgFJqAyPujqHWmikOW6oB2C5ExM=
X-Gm-Gg: AZFdTZdZp+un1GDcnFRoaGSq475c5Q0XNSTwg/O1c8vB2UCL8Mt84vGqYboHW+OmBMp
 ag+MaOXMk0YU+8OJmpaDogqIJcJORonZfRgiP08OgpAZ2dwxakIlPnIOe9rGfQuNcYi2ZbInRHa
 hnJYN+fAge+GuZAoGr3qOfGyTPpBz0jnWg6pJTfvUE/Hs+DLa9MZW+5Y5/eMaQffa6rWMzF8ZtT
 MzAU60tnshqot1UXn2FUCmD5Qtz0ssP8LpbNnT3REOi3yUYrgnxgdtXlY0zavQsh6n/4LN+t5A6
 Dg7uybTkmvNYDgUpm6QADfHZDMpaGpnLe1lsemL8748WJbUX+yI2Nm+YtqPYJcWOJ1WacX05sht
 XiOrQ578qjsVQ1fu4bxe6GmiBojVfQLTJLpV9BgQPFK1VEUnCQVH0VeT7jhGNKbIt51QHIybLTl
 l2ufvXcZqMFGQHhSM470VxBKo/1epwd71z38MEAdnM0dTaciF9WUJKCZ3TS2XRyedgM0Nzo5McO
 lesI74ngwNmkuNJZSfoS4PdjCp+F5FJE24JHlO8LBjPlWaY/MBDW/LK3aaxG3qrMaRpD/G6BmSL
 EuBajxLb1glf8SmTwAcslKefpNwWB4EMNmhgGspey7KkS/RNH0RjhUEOwVkIqFuKpwNmPeuc7za
 l14T9XCR4pIV1RqFgrIXwNWNI1Ss+mQ==
X-Received: by 2002:a05:690e:168e:b0:682:230e:4a78 with SMTP id
 956f58d0204a3-682230e52f4mr2211d50.84.1797983792104; 
 Tue, 22 Dec 2026 15:56:32 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:378d:d973:2dfe:52ce])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681e8949b64sm3929255d50.19.2026.12.22.15.56.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 15:56:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 6/9] hw/misc/atlantis_prcm: Add boot mode property
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Portia Stephens <portias@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Hanna Reitz <hreitz@redhat.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>, 
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org, 
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Alistair Francis <alistair.francis@wdc.com>
In-Reply-To: <20261222012301.201324-7-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
 <20261222012301.201324-7-portias@oss.tenstorrent.com>
Date: Tue, 22 Dec 2026 17:56:11 -0600
Message-Id: <179798377160.625402.2813669747274047190.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb12b.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 11:22:58 +1000, Portia Stephens <portias@oss.tenstorrent.com> wrote:
> Atlantis has 3 boot select GPIOs which are sensed into an MMR,
> RCPU_BOOT_MODE_CFG[6:4], in the PRCM on external reset. Each pin state
> corresponds to a bit in the boot mode field. RCPU_BOOT_MODE_CFG[5:4] is
> used by the bootrom to select the boot media that firmware is loaded
> from.
> 
> This adds a boot mode device property to the Atlantis PRCM to specify
> the reset value of RCPU_BOOT_MODE_CFG[6:4]. The register value mapping
> to boot media is removed since it is machine specific. The Atlantis PRCM
> just checks that the value fits within the field width and writes it.
> 
> [...]

Reviewed-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

