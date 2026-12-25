Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E0F606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 20:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lJiOOy2V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhCI4-0003t9-4k; Fri, 25 Dec 2026 15:53:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alexivanov@google.com>)
 id 1xhCI2-0003t0-M5
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 15:53:26 -0500
Received: from mail-vs1-xe30.google.com ([2607:f8b0:4864:20::e30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alexivanov@google.com>)
 id 1xhCI1-0005m2-4Z
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 15:53:26 -0500
Received: by mail-vs1-xe30.google.com with SMTP id
 ada2fe7eead31-7dbbdb25f95so2022321137.3
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 12:53:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798232003; cv=none;
 d=google.com; s=arc-20260327;
 b=akswcDeSDpSPVqaUzC91iqS6Gz6IsjISDD7ztE0V/0qEJxj3aK4+1GJ5J+zTaroc6B
 T6OCJBPHuTQjOjU5hSoBJMqsxs8OHXzvaOZC2pNjT9ujwotj+lchckTSZP0fM6NtBJrM
 x6KvGMdpPTNCuhlLf3HJoBKwqhrGBdjdE+dcSCJwkrAK7HwCnl812/HFKA0L5Y/AIS3R
 /3UqOxgTjF5kzZtla9yt52Xpbv7FMpBJnda5oR7dQy3JurkqiU3TDIflhC3g4f/ZP1+h
 qfY1N7bUo59shbCcUhhiMO3Qzob2cYJEmOkdYV9VGuqLlDJ7jOXGZgclidWeGpXJKXRy
 bNBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=xzCsVxn+sjInQFz8T4u0LXpoCCXnlrGCIlA4BB6wZb4=;
 fh=2M5cOVx75KNRdMWH7V7aiDMHZ0wUteJ99qztkowd7ic=;
 b=r4kxO8ki444jWYXV6fT1hHAvM0WEEG59+wizezO4yasGHzBnkmO1kEdtfNG8wchcUG
 EKNqh5VmCEDaP+G5ISKcyxTTbI3n/Ey7CSUXV9Y1Pzyk3MHlHrjJnRUp8HZdcFztasvq
 QMHs7sm3VYLtqid1p5RMXdnOWRV5JyIQiKSxA/6JyxaU7leoJLnSKpYt7ZvPXInOqKyw
 zdhhF5vk+E3gs5kthhftcb6FirPgli+lYfthOCq6TNwPJWM49raDmT8fiyVjOPLTPrCU
 0jZb0ST/sPnJg+c3NryHD7YeUYwOCVEfPVVVsD/hR2PY3dRYf38bBuB06JJxaStjDHJh
 umuQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798232003; x=1798836803; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xzCsVxn+sjInQFz8T4u0LXpoCCXnlrGCIlA4BB6wZb4=;
 b=lJiOOy2VBqJ4XHGPI9N68xk8OKhMcLZ62BAkk2W0beTCCh84CzML1qjNYswPgoB3pW
 1xmvz9vbzduDLvxIgK2Ag2k0fJEvfnRtiRqRWalrq1Rpsxk9QRdZ3Osx/4/cf1je5Eot
 49GA6UPivLBgkc/UYtnvSguWcHreRkZb8Ygxa66yzLWHUWscU/wNtAb4PU/omJPOvPN3
 7YtAGe0O9RQkGNGDaUkmiap7WubalPl8VGgMjBRy9iYcCXWlywGz4XOiYXAUAv5OWr0Z
 f591avBb+HwKYEEZxgEx5nAIE1CdSe1OjcFuypW8pkQDvbWkPdwKy8QAp/EZoN+F3gVS
 CnnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798232003; x=1798836803;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xzCsVxn+sjInQFz8T4u0LXpoCCXnlrGCIlA4BB6wZb4=;
 b=BkOclKVaixj+fhBIHgvG+Aibltr4LL1hskLE1EZpTrr1Xin+lSiM2unCSNktTUJ1w3
 9XfnSEucMVGVoX/vHt+mTB69s8zKTNTJIXbIxCjSukj4bqvc10e2zbde4TZxjpsmWLNl
 i7YA9Kw9I/wu6aUluyl/O2XD5dwX4Nmitd4xOecOV4dV1T1wd6talGV6UGbAYJvpyK1l
 TT/9OC8qUrRdJ8kVW0jRV0XdE/7NV7imoxShRswJ3uwebNi+mNJJOAQSsMfj0Vn8CRYj
 eMxcneRCiTPweIUdfksm/s3TU5YZa9obrKpEX+fhgagcsBNloOnxTayBHcU1E3hL/5RE
 RxTQ==
X-Gm-Message-State: AB4q+uHpxv30u4wHwWrXj5RoyDxo2mkhdlpJbh7d6B4V4/45YQwu/MDp
 9j49O2eRb1+1FeHmIqleIuW6c4Xitz8lKloORCq8/EfYmgPGrdvsxU2WvZ+kovfQaBwSQIKmrJm
 ZOD4f0lZXBJljS14f7OBkAXbfibWiP/sN5q/InLeM
X-Gm-Gg: AZFdTZdoOL3gkr5C56O9dDTSpkRBD2kGWEkV+u5QEHFRTx++9ik9y+0iZcpjqi/8rlc
 I76Vk9adRnz5AbFg3E4ZZzb+YwovFI8LFAvZEcKM3tTmNYp5X2ngxrrUhdCJ9JhnDvcHWQnEN5l
 jnnnh4ftZx4/RtTgkZCGPMlxwgfq55kyDZ0FOzbMc8hho4jnk2X2K0gi4iDjkv80/pNSbrrU00a
 2yM6yIiqcNjkjrWAao0eQuvmCbk2cA3AIklRt/ZRgfbDZr+BCwMZFKumysex326Tj/q+pva7fF4
 RBLOD1yzx306ynfUhyXBMhKCa2UzZ9DbsVwUuZPruRjUfBlQClQUaxINZHqtCrqTH+u0bZyHvA7
 undh0BwJlIr08d+1kbGQKJ8XzE4b1acoUF65ejqBnr3oupK7TzCqOVx1Bma4lLHYmLWggxdXJ6i
 HiQxxM24g9tBeySg==
X-Received: by 2002:a05:6102:8097:b0:7d2:d9c0:2e96 with SMTP id
 ada2fe7eead31-7ddc00dc8bemr4486615137.31.1798232002630; Fri, 25 Dec 2026
 12:53:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225163135.3822200-1-alexivanov@google.com>
 <875wwhktjp.fsf@draig.linaro.org>
In-Reply-To: <875wwhktjp.fsf@draig.linaro.org>
From: Alex Ivanov <alexivanov@google.com>
Date: Fri, 25 Dec 2026 12:53:11 -0800
X-Gm-Features: Aa3M54r-hoA1cIzmhsN0_m4zTVYK7iMcGfuZUmpz5WkACLGylzN0fxOEneb9asA
Message-ID: <CAG+10Pd+ixSECVnBTzRv9KHxQJC7GMPa1_AxCEzuoTVsR+nHWQ@mail.gmail.com>
Subject: Re: [PATCH] accel/tcg: fix counter underflow in victim TLB accounting
To: =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>
Cc: qemu-devel@nongnu.org, richard.henderson@linaro.org, pbonzini@redhat.com
Content-Type: multipart/mixed; boundary="000000000000be97ed06637b8323"
Received-SPF: pass client-ip=2607:f8b0:4864:20::e30;
 envelope-from=alexivanov@google.com; helo=mail-vs1-xe30.google.com
X-Spam_score_int: -180
X-Spam_score: -18.1
X-Spam_bar: ------------------
X-Spam_report: (-18.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.499,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000be97ed06637b8323
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

We have seen this a few times on several simulation workloads. It
depends on the code placement.

I built and tested this standalone reproducer against upstream QEMU
096b0687e608, with and without the patch.
See the workload source in the attachment.

Workload details:
Machine: QEMU mps2-an500, Cortex-M7, TCG.
Dependencies: Clang, LLD and qemu-system-arm. No OS or external firmware.
Operation: Enable the MPU with privileged background access, then
repeatedly disable MPU regions 4=E2=80=9315.
Iterations: 50 rounds, producing 600 MPU_RASR writes.
Variable: Only code placement changes between the two test cases.

The key is that the instruction page and MPU registers compete for the
same software TLB slot:

Address                                         Initial TLB index
0xE000ED90 =E2=80=94 MPU_TYPE        0x3B
0x2000EC00 =E2=80=94 conflicting code   0x3B
0x2000F000 =E2=80=94 control code         0x3C

Median host CPU times across six runs:
Conflicting code placement: from 1,371.75 ms down to 25.28 ms with the
patch (54.3=C3=97 speedup)
Non-conflicting: from  25.61 ms to 25.53 ms

This independently reproduces the 53.9=C3=97 improvement reported. Thanks.

--000000000000be97ed06637b8323
Content-Type: application/octet-stream; name="an500-mpu.S"
Content-Disposition: attachment; filename="an500-mpu.S"
Content-Transfer-Encoding: base64
Content-ID: <>
X-Attachment-Id: 

LyogQ29weXJpZ2h0IDIwMjYgR29vZ2xlIExMQy4KICogU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6
IEFwYWNoZS0yLjAKICoKICogU3RhbmRhbG9uZSBDb3J0ZXgtTTcgTVBVIHRlc3QgZm9yIFFFTVUn
cyBNUFMyIEFONTAwLgogKiBBSS1nZW5lcmF0ZWQgdGVzdCBjYXNlLiBSZXZpZXcgdGhlIHNvdXJj
ZSBiZWZvcmUgZW5hYmxpbmcgc2VtaWhvc3RpbmcuCiAqIFJ1biBpbiBhIGZyZXNoIGRpcmVjdG9y
eSBjb250YWluaW5nIHRoaXMgZmlsZS4gVXNlIEJhc2ggYW5kIENsYW5nL0xMRC4KICogUmVwZWF0
IHdpdGggZWFjaCBxZW11LXN5c3RlbS1hcm0gYnVpbGQgb24gUEFUSC4KCmNsYW5nIC0tdGFyZ2V0
PXRodW1idjdlbS1ub25lLWVhYmkgLW1jcHU9Y29ydGV4LW03IC1jIGFuNTAwLW1wdS5TIC1vIG1w
dS5vCmVjaG8gJ1NFQ1RJT05TIHsgLnZlY3RvcnMgMCA6IHsgKigudmVjdG9ycykgfSAudGV4dCBh
ZGRyIDogeyAqKC50ZXh0KSB9IH0nID4gbXB1LmxkCmZvciBhZGRyIGluIDB4MjAwMGVjMDAgMHgy
MDAwZjAwMDsgZG8KICBsZC5sbGQgLWUgcmVzZXQgLS1kZWZzeW09YWRkcj0kYWRkciAtVCBtcHUu
bGQgbXB1Lm8gLW8gbXB1LSRhZGRyLmVsZgogIGVjaG8gIkNvZGUgYXQgJGFkZHIiCiAgdGltZSBx
ZW11LXN5c3RlbS1hcm0gLW1hY2hpbmUgbXBzMi1hbjUwMCAtYWNjZWwgdGNnIC1kaXNwbGF5IG5v
bmUgXAogICAgLW1vbml0b3Igbm9uZSAtc2VyaWFsIG5vbmUgLXNlbWlob3N0aW5nLWNvbmZpZyBl
bmFibGU9b24sdGFyZ2V0PW5hdGl2ZSBcCiAgICAta2VybmVsIG1wdS0kYWRkci5lbGYKZG9uZQoK
ICogQm90aCBndWVzdHMgZXhpdCBzaWxlbnRseSB3aXRoIHN0YXR1cyAwIG9uIHN1Y2Nlc3MuIENv
bXBhcmUgdXNlciArIHN5cy4KICogVGhlIGZpcnN0IGNvZGUgcGFnZSBhbmQgTVBVX1RZUEUgc2hh
cmUgVExCIHNsb3QgMHgzYiBhdCAyNTYgZW50cmllcy4KICogVGhlIHNlY29uZCBjb2RlIHBhZ2Ug
dXNlcyBzbG90IDB4M2MuIFRoZSB2ZWN0b3IgdGFibGUgc3RheXMgYXQgemVyby4KICovCi5zeW50
YXggdW5pZmllZAoudGh1bWIKLnNlY3Rpb24gLnZlY3RvcnMsImEiLCVwcm9nYml0cwoud29yZCAw
eDIwNDAwMDAwLCByZXNldCAgICAgICAgICAgICAvKiBUb3Agb2YgQU41MDAgU1NSQU0sIHJlc2V0
IHZlY3RvciAqLwoucmVwdCAxNAoud29yZCBmYXVsdAouZW5kcgoKLnRleHQKLmdsb2JhbCByZXNl
dAoudGh1bWJfZnVuYwpyZXNldDoKICAgIGxkciAgcjQsID0weGUwMDBlZDkwICAgICAgICAgICAg
LyogTVBVX1RZUEUgKi8KICAgIGxkciAgcjEsIFtyNF0KICAgIHViZnggcjEsIHIxLCAjOCwgIzgK
ICAgIGNtcCAgcjEsICMxNiAgICAgICAgICAgICAgICAgICAgLyogQU41MDAgaW1wbGVtZW50cyAx
NiByZWdpb25zICovCiAgICBibmUgIGZhdWx0CiAgICBtb3ZzIHIwLCAjNSAgICAgICAgICAgICAg
ICAgICAgIC8qIEVOQUJMRSB8IFBSSVZERUZFTkEgKi8KICAgIHN0ciAgcjAsIFtyNCwgIzRdICAg
ICAgICAgICAgICAgLyogTVBVX0NUUkwgKi8KICAgIGRzYgogICAgaXNiCiAgICBtb3ZzIHI1LCAj
NTAKICAgIG1vdnMgcjYsICMwCnJvdW5kOgogICAgbW92cyByMCwgIzQKc2NhbjoKICAgIGxkciAg
cjEsIFtyNF0gICAgICAgICAgICAgICAgICAgLyogUmUtcmVhZCBEUkVHSU9OIG9uIGVhY2ggY2hl
Y2sgKi8KICAgIHViZnggcjEsIHIxLCAjOCwgIzgKICAgIGNtcCAgcjAsIHIxCiAgICBiaHMgIGZp
bmlzaF9yb3VuZAogICAgc3RyICByMCwgW3I0LCAjOF0gICAgICAgICAgICAgICAvKiBNUFVfUk5S
ICovCiAgICBzdHIgIHI2LCBbcjQsICMxNl0gICAgICAgICAgICAgIC8qIE1QVV9SQVNSOiBkaXNh
YmxlIHNlbGVjdGVkIHJlZ2lvbiAqLwogICAgYWRkcyByMCwgIzEKICAgIGIgICAgc2NhbgpmaW5p
c2hfcm91bmQ6CiAgICBjbXAgIHIwLCAjMTYKICAgIGJuZSAgZmF1bHQKICAgIHN1YnMgcjUsICMx
CiAgICBibmUgIHJvdW5kCiAgICBsZHIgIHIxLCBbcjQsICMxNl0KICAgIGNibnogcjEsIGZhdWx0
CiAgICBsZHIgIHIxLCA9MHgyMDAyNiAgICAgICAgICAgICAgIC8qIEFEUF9TdG9wcGVkX0FwcGxp
Y2F0aW9uRXhpdCAqLwogICAgYiAgICBkb25lCi50aHVtYl9mdW5jCmZhdWx0OgogICAgbGRyICBy
MSwgPTB4MjAwMjQgICAgICAgICAgICAgICAvKiBBRFBfU3RvcHBlZF9JbnRlcm5hbEVycm9yICov
CmRvbmU6CiAgICBtb3ZzIHIwLCAjMHgxOCAgICAgICAgICAgICAgICAgIC8qIFNZU19FWElUICov
CiAgICBia3B0ICMweGFiCiAgICBiICAgIC4K
--000000000000be97ed06637b8323--

