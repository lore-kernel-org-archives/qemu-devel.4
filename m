Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7A7606A683
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eJBw4InA;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gzF5Ijz2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjAUT-0005s3-St; Thu, 31 Dec 2026 02:22:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xjAUL-0005rU-5d
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 02:22:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xjAUI-0008Fm-RB
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 02:22:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798701729;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+hOzw1FYjFgBM/TFtnQvuc4/ueW3afg4HmDc7lIOZSY=;
 b=eJBw4InA+FckGdD/tebhWSnSvI5UYz7kq3q11ML6lQaQMxhgRRJUpXDGGrLp5rhhVsFE0n
 xVoQxXEjERBnVPasVS/27Y2RwGOomwV5x+KzG5jlXDetYl3J8sn23cfVpj3clkqYE2HE6M
 fJ9QmR7AYoyX9LvngbbYg14wv6+2GuU=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-541-Z69D7kVGPw6yKINPAMXfQA-1; Thu, 31 Dec 2026 07:22:04 +0000
X-MC-Unique: Z69D7kVGPw6yKINPAMXfQA-1
X-Mimecast-MFC-AGG-ID: Z69D7kVGPw6yKINPAMXfQA_1798701723
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f71d93650aso81334745ad.0
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 23:22:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798701723; cv=none;
 d=google.com; s=arc-20260327;
 b=PbLp6cg6fLG8aqxJd5BK9Y4qrHHTUNZ6rAjck4nRxG+mi9Pcz0nqdZmVXai3dwzoTw
 IlbA2qTPngXH5/VqsLGPUDSDFL0kQUEZr2+CsaUW3YK9dBVN/SyMlippAjpQm269Yzr+
 heL3a2Vl1r6zrzaeanN8nF3doXOdKROmZ/6WSC0qFttWTUKZ2f4zAWYSAv1THSfUf7GJ
 wPfw6tJTaLdDW+obsS4MHxtgtxtJDWVUGz/1JYulPcbkGD7FeP/9rxV8LgZ2+CXbHOXt
 BsiO2fevCIMvT9a9DP9jx0iVjKlsJLCU2g+OLEFpiniXmp76y0N08hETQ/5bIqDSaBbg
 YrgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=+hOzw1FYjFgBM/TFtnQvuc4/ueW3afg4HmDc7lIOZSY=;
 fh=sz6+HnpliULd0XGbRFWYmq16hBRE16cSUmoG668WD4U=;
 b=LGXqMUcoGdFlnG5i29QMJCEfEV4uVKFrFXVV69cGGPC6rh+HTqYwwbdjtl7he/raur
 7Jd86MAL/eb6N0fWO7GvFAHmDJAadi+VH4R56AcoYEZGabCxeu3n5kXnld6k9rAVTzQJ
 SBxY8pg+QDHmmzR25v3m6V9Qrk9GLEJg9QEiKtCQUvUZptajf/5+aqGPJ67gfnDC7Hmx
 rcU+VAhs5XUKYY+uvAfsmBY4iJodJawC/Wydmh+F3jPuTBoDAJcoy1ONSqRkq3aYHxxr
 C50hKwzslDcStY4ghAv7+jMZGUWX6kMPjiti9LB8nYe31SRSSa0lZcPHzVBR7xMeXY3l
 6QCQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798701723; x=1799306523; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+hOzw1FYjFgBM/TFtnQvuc4/ueW3afg4HmDc7lIOZSY=;
 b=gzF5Ijz2gmgNM+o5Rx1zBXNbgQ7Vtf1+/HAABFWX2QWF7k1CBE1PVa8IT3wU0L7UP9
 E/NzroEzYzghWYSdyC3izwtzRhSIBwKwlZHfJib18hzhvwbAWFtGKjkZvM6ro74UJbPw
 0U9oWmO40TuVSJe/4uZ90ItDSxbPj7iRgwDzUspH7rOwGe6gBoTmBZElq66W97d7nel7
 xFGaMd/Crta9DckGZJWOblkN6vpMTbkStc3iVYbl94N6Fj4P5OQFRh6M3GxwQyyPJVdm
 mMIWW9zAzmS94sFb829HG8Irt3zJ26Sgwr+ji1neZJxZbh49f5RPHFvXkqLq/ZBjpkaS
 SMvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798701723; x=1799306523;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+hOzw1FYjFgBM/TFtnQvuc4/ueW3afg4HmDc7lIOZSY=;
 b=zWCY3kjrC2j5yEr1hhs71Mun/f3elYHBW/GyroYmhnQjWVVrt53N7PfiJeuTAqpFyc
 h3R0ORrWhb4CioOa+XBMOLZYigUBG8FC6CKeJWTNl7KpUknKhsNzev/4fpaBJSgWNfRq
 ChQBqg0HKVxVksgax7fRlhHJJr0EwNqjcOwk2BbkHJKYMSi7NKJ9KEYxvNFf2dDiEf3f
 ltrux81CTAsFDt+fpNDa23NdepcVoqjgpKO0qXNx1empzha4vArXiWJi+Wg3xh07OHRH
 FGuyq3xppcH1eV3UOWWO9F22NqrANEQYOVu3fsPs9Ji8tNo0oOkmdTuDN8NIRcit0H8p
 uI0g==
X-Gm-Message-State: AB4q+uH3/1pMSSALsyVX+HaXskahcxAa61Zi7Z0on0WZ0HfSvYVN+OqX
 FnXWnJ/Fqk47ERSEnbKmPxCb0F9+5G1H8LHSLuvc5tlllzWo+/4nU+HsP1M4UC0mFXwPgCbze/w
 tM6n4KwOA7DQw/Il+dzgdD9ySsXkuf8dPa5Dh9MGUatvscecPFCy41qE5d8invMlkkkEaHfyn3f
 Tv9wD8AXHX7dEMfkkK/+A0+p9fCWhqfvk=
X-Gm-Gg: AZFdTZe+fQT4PL5cqObT3kR/K6EPuPAnowSpZgxEgBUz1rBBDwnzHK14cC131Ge4lFD
 OvAa2juZNHSb93d2B9w+JmW2ELItBojT029sxZCoAXb7klisfNPWWqpHz+S3U4QqE8DdAiz6ECe
 j424eeB3byTnjsqPTOCD0mHatluBgTf7o6f3j2PyHhapUGS+BxXpeoIAzioab9A4xXm7JpEm7JO
 SjLhXSI9lPD7tb9L98VpOEnzpGInIXexDuPo6DcSfoXpdp4x5jGYaWxFwZFCRENQmBm/vQ9zE32
 dL330cUEyPn7
X-Received: by 2002:a17:903:189:b0:2f5:7ba1:2b1b with SMTP id
 d9443c01a7336-2f7723a4bafmr227328575ad.41.1798701722729; 
 Wed, 30 Dec 2026 23:22:02 -0800 (PST)
X-Received: by 2002:a17:903:189:b0:2f5:7ba1:2b1b with SMTP id
 d9443c01a7336-2f7723a4bafmr227328485ad.41.1798701722215; Wed, 30 Dec 2026
 23:22:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <PSAP153MB0600D204B835C6EB27685519E32FA@PSAP153MB0600.APCP153.PROD.OUTLOOK.COM>
In-Reply-To: <PSAP153MB0600D204B835C6EB27685519E32FA@PSAP153MB0600.APCP153.PROD.OUTLOOK.COM>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Thu, 31 Dec 2026 11:21:50 +0400
X-Gm-Features: Aa3M54rG0KQqSPhnwTbGnXJiqrimuVts9oltM5RcdOe1rVDoO8HKDJliUSnAhEY
Message-ID: <CAMxuvayqJ0qMxdk=P-j0UPeHi035ngesX+Rt53qrYrKz9YC3-w@mail.gmail.com>
Subject: Re: [PATCH 0/3] tpm: Add Microsoft TPM simulator (mssim) backend
To: "Derek Lee (UST Global Inc)" <v-yidalee@microsoft.com>
Cc: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "stefanb@linux.ibm.com" <stefanb@linux.ibm.com>, 
 "armbru@redhat.com" <armbru@redhat.com>,
 "eblake@redhat.com" <eblake@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 "berrange@redhat.com" <berrange@redhat.com>, 
 "James.Bottomley@HansenPartnership.com"
 <James.Bottomley@hansenpartnership.com>, Marc Chen <Marc.Chen@microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Thu, Dec 31, 2026 at 10:42=E2=80=AFAM Derek Lee (UST Global Inc)
<v-yidalee@microsoft.com> wrote:
>
> This series adds a "mssim" TPM backend that connects QEMU's TPM
> frontends to a TPM 2.0 simulator speaking the TCG "mssim" TCP protocol,
> such as the TCG TPM 2.0 reference implementation
> (https://github.com/TrustedComputingGroup/TPM).
>
> The existing swtpm "emulator" backend needs UNIX-domain sockets and
> file-descriptor passing, so TPM support is disabled on Windows hosts.

Windows has AF_UNIX since December 2017. However, it lacks SCM_RIGHTS,
but that can usually be worked around with WSADuplicateSocketW().

As anyone tried this approach?

> The mssim protocol is a plain TCP stream, so this backend also works on
> native Windows hosts. We use it to validate UEFI firmware TPM support
> with qemu-system-x86_64 on Windows.
>
> Patch 1 adds the backend, its QAPI options, trace events and "info tpm"
> output. Patch 2 enables TPM support on Windows hosts while keeping the
> passthrough and emulator backends POSIX-only, and skips the swtpm-based
> qtests on Windows. Patch 3 documents the new backend.
>
> This continues James Bottomley's "tpm: add backend for mssim" series,
> last posted as v11:
> https://lists.gnu.org/archive/html/qemu-devel/2025-01/msg00541.html
> It is an independent implementation of the same protocol, and it
> addresses the review comments on v11: the copyright holder is stated,
> no reference-implementation header is copied, byte swapping uses
> cpu_to_be32()/be32_to_cpu(), types are registered with DEFINE_TYPES()
> and the QAPI version is 12.0. In addition, it supports Windows hosts
> and power-cycles the simulator on guest reset so that firmware can
> re-run TPM2_Startup after a system_reset.
>
> Patches 1 and 2 were written by Kun Qin while at Microsoft. He asked
> me to submit them upstream but has since left Microsoft, so his
> Signed-off-by could not be obtained. They are submitted with
> Microsoft's authorization as copyright holder; please let me know if
> anything more is needed for this.
>
> Usage:
>
>   -tpmdev mssim,id=3Dtpm0[,host=3D127.0.0.1][,port=3D2321] \
>   -device tpm-crb,tpmdev=3Dtpm0
>
> Kun Qin (2):
>   backends/tpm: Add Microsoft TPM simulator (mssim) backend
>   meson: Allow TPM backends on Windows hosts
>
> Yi Ta Lee (1):
>   docs: Document the mssim TPM backend
>
>  backends/tpm/Kconfig      |   5 +
>  backends/tpm/meson.build  |   9 +-
>  backends/tpm/tpm_mssim.c  | 454 ++++++++++++++++++++++++++++++++++++++
>  backends/tpm/trace-events |   4 +
>  docs/specs/tpm.rst        |  34 +++
>  meson.build               |   5 +-
>  qapi/tpm.json             |  37 ++-
>  qemu-options.hx           |  20 +-
>  system/tpm-hmp-cmds.c     |   9 +
>  tests/qtest/meson.build   |  13 +-
>  10 files changed, 576 insertions(+), 14 deletions(-)
>  create mode 100644 backends/tpm/tpm_mssim.c
>
> --
> 2.56.1.windows.1
>
>

