Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D755606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZ8kcRQ+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYKg-00015F-Cg; Tue, 29 Dec 2026 09:37:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xiYKa-00014Z-QI
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 09:37:42 -0500
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xiYKX-0003hV-Vd
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 09:37:40 -0500
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6d1cbe8fcb0so7186357a12.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 06:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798555056; x=1799159856; darn=nongnu.org;
 h=user-agent:in-reply-to:content-disposition:content-type
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=eshHmzdyzm1ZDsI5gW2S7E385YrXBkkx+Qwa1Zee2t8=;
 b=zZ8kcRQ+gOz5rCLADt42ei5d5d914iqs7k5nfhveC4ZxW5wY3BdUJ9GS+GUQfkRQk/
 ZAR+sZM55aWIUBTEZ9rBTOK3ffs2qgINgH7beI27FaY8KFSvmm4OSDT96vPppHP3P+bf
 DvngJPQHAAJ5FajGKR8tzz0rR08yrc2qulPn9fCSmQjqpGFht7FjGZ20zGDkxeJCpgEE
 zcC62Gkhk52KAEsvvIy8HMPG4q7hkaQbpvnIvGscyaz+TQf7Val8sldUUN24y2CtInRq
 10iqDrm3Z4DT0ScJj/qeJQde9C12tHdW8vEcUje/jQsUV8uhaYsR/7j9jPN5F6TvUx31
 aqcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798555056; x=1799159856;
 h=user-agent:in-reply-to:content-disposition:content-type
 :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eshHmzdyzm1ZDsI5gW2S7E385YrXBkkx+Qwa1Zee2t8=;
 b=WofLczXkJSnGorYmUclr+mO0rQpe+ssi1EKUSsWfEWdQ2aebpO2Q1z1yzbZhJIuZ6+
 zRtZ4rnDI/koRDqL2wvmImX68UhE3DyovQZNGAETxuRzmeR82J6KeT172PEAC5ee3wZK
 jeVuAQyLSuOWf4/fT1sYQDbbOjxZIsKjLHpo67+0RAm1nZYn63HwNNQ6+bYjOQTPk8ww
 MkMYlz1Ffzn+u3u++VO0aLpcnRUbvVqnTebKj2JIrGLlvu/hTftFSoj8salHmxSijEFJ
 3pMQNzwXsWiNwaEDhH91HQ0b9lObpZJoZJWlE/UIECV//UpboS04r5R+aes3CgX/YF3/
 dZ1g==
X-Gm-Message-State: AB4q+uE0MpZKw+aL//b4Crf1O9WG7lAJ/mXPiEWXXgJO3NUyQtFGfUhY
 K+Yk8QS/CeOdZLMPFoez+oLeK5nhXOeeD5maER6uc0+rWKxRXHG7raz3
X-Gm-Gg: AZFdTZdVJtIcHxwHLJ11wsWlm3z0Ur7BMvGUM8k+d/m0hUunVgnGWnAA6q8Zkip2Fd9
 1DqvfleYvrkEt9NadTR2kWaLysDtgYcTM4MkSguXutiDKLKlQjfqHwH+irvC0oCSQO3xro1/ddY
 mBGEq+FGa6tR/KqkGEtV66SreJOb+ItsxXapYqJYdidoBUvRjRgZKa+9e0tdWquo44UU1ENdqEn
 Ow6ktxrGZc/XYxwSe9lQ1iGopSQJHXmfeglt51K2kpeGB48ReQiaxGuMjKptY97GZJ+/0lCGicE
 5zPseIq44NBGP0hZYzjlFO/qP48EHjF2Y29ppHMXcULlkAhdDMEsu1PfZy2y4iN+ziT2Hu1D0f9
 Xj695VUKsZFx5MOGz0XIQ29OiaTptQ2BQa+KNN+UGIMXHjx+Zntje5TLq4L+bq8/ACdgZMyYLQ7
 a3GPcNioYmsPHKAuQj+lGGyagGiRo7fLUJpbsv0KH++su02S3SBQGSEfoxHBLJxMcJgSmJx/2cE
 HqIThuh7PRP+zWxTMQDNxjC0+Yph5DXCq0/o1GeAc2whzR2cZoEvyHOY1gB5LKsJ05cB0IgO/iu
 HWnoIFGIYi0381PFZxwbE8j8IBzrNjQsvgT/HTtb954zN4cNSRFziVW5IqOhosT2VWQb5YfwG56
 erJBWkYvRwP389lrWV7S+ySlLbUxxY5ddeOMztjHkXiSiP7/w
X-Received: by 2002:a05:6402:50cf:b0:6df:8e31:80ac with SMTP id
 4fb4d7f45d1cf-6df8e318208mr841037a12.29.1798555055609; 
 Tue, 29 Dec 2026 06:37:35 -0800 (PST)
Received: from tulp
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d5edbbe824sm4787001a12.23.2026.12.29.06.37.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:37:35 -0800 (PST)
Date: Tue, 29 Dec 2026 15:35:08 +0100
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: Tim Pambor <timpambor@gmail.com>
Cc: qemu-devel@nongnu.org, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH] qtest: clear SO_RCVTIMEO on accepted sockets
Message-ID: <azPFHJ1NS2KINL30@tulp>
References: <20261229-qtest-accept-clear-timeout-v1-1-779678a3cc52@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229-qtest-accept-clear-timeout-v1-1-779678a3cc52@gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
Received-SPF: pass client-ip=2a00:1450:4864:20::52c;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ed1-x52c.google.com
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  Tim Pambor wrote:

> qtest_socket_accept() sets a 250ms SO_RCVTIMEO on the listening
> socket. On FreeBSD and OpenBSD, the accepted socket inherits it. If
> QEMU then takes longer than 250ms to reply, recv() fails with EAGAIN
> and libqtest aborts with "Broken pipe", although QEMU is still running.
> 
> The timeout was inherited before commit c12ad5378739 ("qtest: fail fast
> when QEMU terminates early") too, but it was 50 seconds back then, which
> was long enough not to matter.
> 
> Clear it on the accepted socket, so that reads block until QEMU
> replies, as they already do on Linux.
> 
> Fixes: c12ad5378739 ("qtest: fail fast when QEMU terminates early")
> Signed-off-by: Tim Pambor <timpambor@gmail.com>
> ---
>  tests/qtest/libqtest.c | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 
> diff --git a/tests/qtest/libqtest.c b/tests/qtest/libqtest.c
> index c6ee2b9c45..da2cc37572 100644
> --- a/tests/qtest/libqtest.c
> +++ b/tests/qtest/libqtest.c
> @@ -145,6 +145,21 @@ static int qtest_socket_accept(QTestState *s, int sock)
>      }
>      if (ret == -1) {
>          fprintf(stderr, "%s failed: %s\n", __func__, strerror(errno));
> +        return -1;
> +    }
> +
> +    /*
> +     * On some hosts, such as FreeBSD and OpenBSD, the accepted socket inherits
> +     * SO_RCVTIMEO from the listener.  Clear it: the timeout is only meant for
> +     * accept(), and QEMU can take longer than that to reply.
> +     */
> +    memset(&timeout, 0, sizeof(timeout));
> +    if (setsockopt(ret, SOL_SOCKET, SO_RCVTIMEO,
> +                   (void *)&timeout, sizeof(timeout))) {
> +        fprintf(stderr, "%s failed to clear SO_RCVTIMEO: %s\n",
> +                __func__, strerror(errno));
> +        close(ret);
> +        return -1;
>      }
>  
>      return ret;
> 

Hi,

I have a similar change in my series which fixes all the test suite on
FreeBSD [1]. Specifically, that is patch 04/10 of that series.

1: https://patchew.org/QEMU/20261223145742.35177-1-bogorodskiy@gmail.com/

> ---
> base-commit: d8d713c81edf8f2392b8010c1802ef478d6ac118
> change-id: 20261229-qtest-accept-clear-timeout-5e77c3df8f6c
> 
> Best regards,
> --  
> Tim Pambor <timpambor@gmail.com>
> 
> 

