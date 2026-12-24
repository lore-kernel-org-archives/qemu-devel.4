Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39631606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgJwSRxe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xge1W-0000yp-7c; Thu, 24 Dec 2026 03:18:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xge1Q-0000yS-J5
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 03:18:00 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xge1O-0002TC-Td
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 03:18:00 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-38a456f1491so102524eec.1
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 00:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798100277; x=1798705077; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A3CkxakYWBmkhADFVN8kIAqORbxpB+1/LJA7fZPVPXk=;
 b=OgJwSRxeHNz9GOttypj+iFk2EPJ2SxMjraNfbUJSABe+pf2YXYEa5J9FJSBgb2zQqV
 U5/UuH6kl9ow2uYQRIk/bN14QM4oyYcnzu8LFDs1SrUIDF9RTTcULRL9ypdrxNPEbDnW
 rrPin27jmJ095wyLYFLH/vixSNEvByE83RNY6FsWEJRlRAdUwQXk3zHVGyZkis1Uf+gI
 mNFdtKPsnIYkFgCNOb9cT+xlbmQRHGkcLXRgXTEuQ8HaUGxtRu065mEk+S8RMwmJrP7L
 h7WOJB/oA1dk+QzRDQYb5/8511HscxUHsYpjYYbvloCnRpZLYjK/TcMyGDzU1ofarcFc
 KUFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798100277; x=1798705077;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=A3CkxakYWBmkhADFVN8kIAqORbxpB+1/LJA7fZPVPXk=;
 b=f4vTeN1ssEK6KxrxiGN2bjhhy1e4QruI/b2TaftSsfAm5y2P2pQoKojyayHh0NheTZ
 wQoewqc+olcPOzBXdPjxjAwiCNMvMs9CmZlXF94l2+qivp6ZqWvb///4bE14XtcXL+42
 cbKRH4Efnkx9k+y/TDEcMUsCf2jNH9uYX55KBtlfQC6hdEDklIsU24H43b8YodZOJOPo
 ci0UAf3C4Sv4BuuQzexXMZP3Y1uCd5PtOB1I+P9Yhx4Vcjh/dGfkUp3LrJObV2FHEpII
 S2gZIPt2lAYuk1tSyQHbbWdmrbHIlBkVO9aVyYgKZ6l5a36NQaAcvcysbF0WmZuItrY9
 oSsg==
X-Gm-Message-State: AB4q+uEzuIdXgIpuPAFgzgSRQjxhxGolkN3H9Eurxe6YjCC/pL1ayztk
 qgJHJdB2BMaWLCN36ZdL7EiGN9qa7h68z3xbeczVGIBrXf2JfRhzOOVL
X-Gm-Gg: AZFdTZdS6L4e77HWpioRYezzQeVnstALY2aVq5ysC7VyHPsujtr8p0cko2MAwD4bC09
 Y2Zy20bBl7r90c5AvUL/xJ8tR41t8i0UTuaq0QCb7Gdf1POKdXtVJRxLp4Ss8t1+hFr+uu6QNRp
 9h8ojwgfSif22eAkkYubTdVxxwkt22ZAJcuGJDencdLyyfRhYDtrPtXnY5KGIDQX3cE0/vX42m6
 tMCo2L9wvii0qRjdTWx9QPWgP5gS6HTldoDEAmqfla6Z+m/ZIGgSqZCSKNycQr/fnh0qzFzyC8T
 HJMj3e4v2kUhEv3n9cVGgR30FCFetJvXUMjB1uR5wYDOKP0LzWiLlgXv8gQ3oe+NhGXHCxZ3P97
 NbEhXF6+WwYWfB29lZR7dH/RA7C687AvUYYNQ/KIzFaASyVKnp+r36+qVERABMgx4tAdHWffwxp
 lbfAzJnU5PenSrpIdu7rdBE+2jxD8e4Gml7MpA5LvGLOXgrJZgKd2TZux16TpStoyLZWWvSrWcS
 z29qrKdKlgR71hF5XOFkhbNDaJemZa8RpWJZYzT/LFIrUUwAG+PyvyBIj8yVk/V8/DIQdx89PFN
 2jhz0vCn85y8Gh0OF+04PhBZvA0vPlsiT4k0V7V/4AX+a9ZyKJXS0BgNokv+dWZutYNxmZrrtJV
 +p+cGWdkL1NX4KIgrVX5Wa+XawGAn22f5ijiccK4aOtQMDMJElCIethE4dwSliEXe+EAfWg==
X-Received: by 2002:a05:7300:4351:b0:389:e2ab:16e2 with SMTP id
 5a478bee46e88-38b1820840emr12385412eec.11.1798100276670; 
 Thu, 24 Dec 2026 00:17:56 -0800 (PST)
Received: from t14.dsi.edu.net ([106.51.251.74])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38bfd67a38asm23566451eec.3.2026.12.24.00.17.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 00:17:55 -0800 (PST)
From: ahhyoushh <iush.wrk@gmail.com>
To: richard.henderson@linaro.org
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 1/2] target/sparc: Fix directed rounding in FNADD and
 FNHADD
Date: Thu, 24 Dec 2026 13:46:08 +0530
Message-ID: <20261224081608.3188221-1-iush.wrk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <a5480371-2427-4550-8ba3-d1cbc655e250@linaro.org>
References: <a5480371-2427-4550-8ba3-d1cbc655e250@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=iush.wrk@gmail.com; helo=mail-dy1-x1330.google.com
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

> I find it annoying that this table does not correspond to the instruction description at #page=207

Table 8-8 for FNMADD specifies the same cancellation behaviour as Table 8-3, which also agrees with the hardware observation documented in the original FNADD helpers.

> It sounds like the hardware is re-using the fma logic.
> Perhaps we should as well.

Makes sense. I'll reuse the FMA helpers for FNADD in v2.

> This will very much want a comment, as the float_muladd_* constants do not match the formula.

The two flags are used to distribute the negation before rounding, since float_muladd_negate_result now negates after rounding. I'll add a comment explaining this.

Thanks,
Ayush

