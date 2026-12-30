Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6986B606A69C
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 02:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySiYoydq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xij8c-0008Gp-Cg; Tue, 29 Dec 2026 21:10:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <koazy271@gmail.com>)
 id 1xij8a-0008G4-KE
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 21:10:00 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <koazy271@gmail.com>)
 id 1xij8Y-0003nl-U8
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 21:10:00 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8e0aee413c2so2382868b3a.2
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 18:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798596597; x=1799201397; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cUULrU8FvQq+NA+f9SJIcd/66K5719k5704g94vrRkU=;
 b=ySiYoydqDE165QbTzryS03Sekt3EAsFH1n0HlJrTTSH/F7dXZ8gLIf7JjhU2hUs8EG
 eEWPjEu9cm5wzU/2hC/L4oj1e4vIv5njd50I4wGzFz3OW7E+ocdbpT+o7XSpcUmTcpOG
 8+5Ef5hS1qd9h1l7ajsG29FCuhIj5HMNcje8JLr62m8U0tWloDq0zOBkHR7uCGA09Xqg
 vRrOY/GkmXq03OzrH/DAKq4dkQ3M88KFeQD/dPxlAX002yuyfnAO0mVBm7qJuaN9zmEk
 BnsbEY5TTjBYpiWV9SeZU6R1LqwrzWPjD3zTiysxU80GuDLYfC1RJjJqa/NIG9Tk8p5Q
 hwsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798596597; x=1799201397;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cUULrU8FvQq+NA+f9SJIcd/66K5719k5704g94vrRkU=;
 b=QkPr5HZ5sNkxXy8Mju5xUU8y0HcRtkJ3WmUZztU4TFTV+pO9s5lyjAxVNgnzf7k9fs
 2/xPZkeEyOd34U/XB983Z2KgTQ7alsQHl3YU/m3wrew5j7OyyG7n213wZ0ES0WZfDj/R
 eGiCHLkTh1iiHocjEM8HUsiCQzQx5vAu3IHkIAZ3mKhTlP3A794Kn4LzFe330WC80iKR
 FaecqA0ZjQ+K1ix+kVVS7Xk7kuZrdeELKC/2gPe0/GAQTXOET4vFYvXd8B5qRmky5oAU
 3VTX2dOXCUk8HTmmoY7azJpAwQVSDuqpZD4Pxgc80Xm/NpMesW6OlWE9g11vlARu9h74
 IPBA==
X-Gm-Message-State: AB4q+uHqz9QvqkJPxOaLc8GO2SGqvOwgPA0CoyP6VGSYTKjrOiypTZea
 Xmi2ocauROuk0qUFp8z9NqNespRJIgBtgLEKdndRHc1dXLkbIzLTyO3E
X-Gm-Gg: AZFdTZdj5MHAL9eOZvgWMEoUDqOo1Fj7GJPxn0SFwVn5WGoA2pvmvasvK1eLpmgr3rw
 Uqfzlh+Ksz9bzxObTlUnWwyz9umV5QKpupR/mx4bwbVV+hUW0xGpNBbMU6YE/H8Wea369Oh2pEt
 iQkOWA4g4/Qd/orzoxWL+R91h2yNySbX0Sjf28ihCWqRxqS1gzeYevtvpF6AEnFIfbH12dGpciR
 lequ+hNhpig87qbCPTLzE4kVG6g/5/KpgFc8m9I+szKgkeseAwliDDi5CFnGjHYx6IZRuQMYFFZ
 deDs63Q2xCNd6Io0nPDPk+jiaMItZtnuM1W0J5UCqxY9glUiK0GdwXg3DGdYnqoR7dT6EUC5Hjq
 FouXLQXycbVFj9graLOgYn9si/lJc1tEpy2BmtexV/5Xz3y1EjBoCWWzNuyCTr6XTIAoySJU/ys
 Y8ysuo2GhV6nrq3qf0YtD4cy8Ab9QVuGzMTV348cTQLC1cakHYrXDqGgU/mhtFx05eCAmjFk0BI
 k8tl9N1P8HPJOCJ1bmFyyi6CLgfsGroTJ0+M2vkOV/WNxU57MH4/Jbx2xWP/+KhQ09Y4mgl4DJm
 zYVLReQ1Xw2VkbSgeBnPf0Kk90GpGdHb580IUOYvXpy4JoGZOxJGjK1MfWkwx+8i00U=
X-Received: by 2002:a05:6a00:288c:b0:8e3:5b2:6d6c with SMTP id
 d2e1a72fcca58-8f274db0694mr20518122b3a.19.1798596597258; 
 Tue, 29 Dec 2026 18:09:57 -0800 (PST)
Received: from [192.168.1.100] ([175.152.159.8])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623a8b5sm23642275b3a.9.2026.12.29.18.09.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 18:09:56 -0800 (PST)
From: koazy <koazy271@gmail.com>
To: qemu-stable@nongnu.org
Cc: qemu-devel@nongnu.org, mjt@tls.msk.ru, pbonzini@redhat.com,
 mtosatti@redhat.com, zhao1.liu@intel.com, kvm@vger.kernel.org
Subject: Re: [PATCH v5 00/22] i386: Support CET for KVM
In-Reply-To: <179828668774.6316.12692044473271203848@gmail.com>
References: <20251211060801.3600039-1-zhao1.liu@intel.com>
 <179828668774.6316.12692044473271203848@gmail.com>
Date: Wed, 30 Dec 2026 10:09:50 +0800
Message-ID: <179859659084.3544.1380657134006572132@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=koazy271@gmail.com; helo=mail-pf1-x42a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Following up on my December 26 message, I have prepared a smaller
alternative to the full CET backport. Would stable-10.0 consider
masking SHSTK and IBT on x86 KVM, given that this branch lacks
support for saving and restoring the corresponding CET state?

In the field, PID 1 (systemd) in an Ubuntu guest took SIGSEGV in
libc. The guest kernel logged page-fault error codes 0x44 and 0x46.
In a separate reproducer using a custom init on stock v10.0.16,
PID 1 faulted with error 0x44 in all five runs with SHSTK active.
All five runs passed with the full CET backport.

With -cpu host,migratable=off, stock v10.0.16 exposed SHSTK
(CPUID.7.0:ECX[7]), IBT (CPUID.7.0:EDX[20]) and XSAVES, but did
not enumerate CET_USER. CPUID.0xD.1:ECX[11] was clear and
CPUID.0xD.11:EAX was zero.

The proposed change against v10.0.17 masks both bits in
kvm_arch_get_supported_cpuid() for CPUID leaf 7, subleaf 0. It adds
10 lines across target/i386/cpu.h and target/i386/kvm/kvm.c, with
no changes to VMState.

The patched v10.0.17 builds with KVM enabled. All 42 existing cases
in test-x86-cpuid-compat passed. An offline comparison using 5,276
CPUID input vectors found no differences beyond the two intended
bits. I have not yet run a guest or tested live migration with this
variant. I used AI assistance for the code and testing.

The trade-off is that guests previously offered these features
would lose access to them. This changes the guest-visible CPU model
even though the migration format is unchanged. The full backport
preserves CET, but migration to unpatched v10.0.16 failed with CET
state active.

1. Would you consider masking both features, or only SHSTK? The
   reproducer exercises SHSTK, but IBT also uses CET control MSRs.
2. What migration compatibility cases should I test before submitting
   a patch? Would you prefer this change in kvm_arch_get_supported_cpuid()
   or in CPU model feature filtering?

I am happy to run further tests. No patches are attached.

Thanks and regards,
koazy
koazy271@gmail.com

