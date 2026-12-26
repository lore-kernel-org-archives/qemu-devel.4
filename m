Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27806606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 13:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNkEntoX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhRTf-0002C6-FH; Sat, 26 Dec 2026 08:06:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <koazy271@gmail.com>)
 id 1xhQWD-0008Kr-Nc
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 07:05:03 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <koazy271@gmail.com>)
 id 1xhQW5-00050w-L1
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 07:04:56 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so2664606b3a.1
 for <qemu-devel@nongnu.org>; Sat, 26 Dec 2026 04:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798286691; x=1798891491; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jWxhqmmK7yw41yZVF44h+15NVYKa1e+Nili/oXkTLrE=;
 b=JNkEntoX5p5k/VRcBMiVYeFh3TNoNkxRI9j3su9VkbZ6NAwbAq7z44rLK4iVACV5AW
 SrbhgackdejAi6WDnEEuvvGe1UnWRhMf6bY1fyTQofjbsY/lwo++rg3u0Nc6ptppOnw3
 VTP1mx/E3OxxEe2DaCj+8j+xtctm+kJnF+vPENv2cNoGORbxQKSR8MvzLuvNhKdCYJlV
 SHAhxXp2t+LdZ+XezSyKfSw01Ewzdn1HIf1Lgy7ufLt6MdKHUkmR4NDKKI6gtc38wmd2
 sKuGOqR5wMoGksoo+iRgMGprdnQI2hsn2RbrMr+zYC5C79UV4jz3eBk9bzeFGqzro+t9
 iJIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798286691; x=1798891491;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jWxhqmmK7yw41yZVF44h+15NVYKa1e+Nili/oXkTLrE=;
 b=HpOuFfXryvO12YjtJ70ibg6Mmv/4f8PlN9FF2cz6DrqE14PLdkbTcyi/6NaFQ3ZH0b
 WplNDVnbTNx6e9ulX/4RH3OTRL9gdKlOgZ+D0HurIz3vQAnMP2Tk9nfFhbDAzJCpydzj
 0y0zcBVLnJGQ4ULpb5DepzJ+PQxFHBTquxxqmjuwp8kkoqF38fE9aLh4l3FhaZOKer/F
 is9m05sdPLq2qAnbrXR2NhwbXneGBJ1GnlicK6rdLGN5021eGIRcwj1iJ/OLIGeFabPm
 rzG+BDvhH1rKXkz/2wQ9qzQHhAklbeMja7d0Ba+yOzFJ14cX83T+2CLJiFZdmzPS+jFr
 fZzg==
X-Gm-Message-State: AB4q+uFSYN1Ko3qu0WTWg/gjw6+ylzo4Ksnl/lRdDS1oL0UTK9LNvPSS
 Lh6AGz4ESIC8LdqD07HnDVMa3FyRnnHZFxyUnOKEWha9lHYTi/GBc+PN
X-Gm-Gg: AZFdTZfDmddsl+SwTKm6kMmaCD8TcIyMTipdRgaRVvmivieothUFOoYoJdJHQ59V7aQ
 KYRCcQ91/UWABLXs9nZfhaGB1xwaKBFui3lK4Rn60wRMQWE5k4SE+tCxlIYfxLCoZioEN/esRA0
 kNMaqdeIYxYcRyy4dUrksY2A0oSolTRjhALqCFaoQvJ1DFTQyetB2QyLPdJPDY1HJJDWSDqPZs7
 Uf1v8hCXHnb6SbalsNNy4isbyXau0g+T0eOw9kviHD78ZCuUHSCkPGUZ+uX8Jcg9WJNsz8T3kJ3
 Mun/+4uLR6G5dgxaHNF3cDAdwzqlyr7VSOMShdLrsFSGSqz/jkUlyXq8WVaMJWCx9l8ASB/TxMq
 sl4Vke+KhpjVB6Z2yXGXjwFVcYeX/T1MBJkZ/X7xBKFdYo1x1EzB7604r0okw+R5BSbxtC7765i
 MKiHeva8eyX+buyrbqn5iQfb4gh0AXJKq0AEy35FgjRFkN7q3Mq4Hl2NLyzYfxKRyYoDvWgKT5V
 SAOo5k4f68WMkOYPVA8x4Sx7Tu7a+2ie45T0UBQysRExvo45s9eR+HTQzJWYdjr0gepbEK5xKaT
 3iIKec35TgDTeP2oGFe6MUx/vzJIgK4uZal8SomqWw1/i9exjFfmQUQ1ncXhV3H4YiA=
X-Received: by 2002:a05:6a00:2e95:b0:8f2:3d03:83ee with SMTP id
 d2e1a72fcca58-8f274e26f97mr11837085b3a.42.1798286691214; 
 Sat, 26 Dec 2026 04:04:51 -0800 (PST)
Received: from [192.168.1.100] ([116.170.9.196])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626c7e8sm16579613b3a.36.2026.12.26.04.04.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:04:50 -0800 (PST)
From: koazy <koazy271@gmail.com>
To: qemu-stable@nongnu.org
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH v5 00/22] i386: Support CET for KVM
In-Reply-To: <20251211060801.3600039-1-zhao1.liu@intel.com>
References: <20251211060801.3600039-1-zhao1.liu@intel.com>
Date: Sat, 26 Dec 2026 20:04:47 +0800
Message-ID: <179828668774.6316.12692044473271203848@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=koazy271@gmail.com; helo=mail-pf1-x430.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 26 Dec 2026 08:06:18 -0500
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

I am a QEMU user and contributor. On an Intel Core Ultra 9 285H, I hit a
guest crash that appears to be related to inconsistent CET state exposure
in older QEMU versions. I have tested a local backport of selected changes
from this series to v10.0.16. Before preparing formal patches, I would
like to ask whether stable-10.0 would consider such a backport.

In the field, PID 1 (systemd) in Ubuntu guests took SIGSEGV. The guest
kernels logged page-fault error codes 0x44 and 0x46, indicating user-mode
shadow-stack reads and writes, respectively.

With -cpu host,migratable=off, stock v10.0.16 exposed SHSTK
(CPUID.7.0:ECX[7]) and XSAVES, but did not enumerate CET_USER.
CPUID.0xD.1:ECX[11] was clear and CPUID.0xD.11:EAX was zero.
The extended-state table lacks CET entries, and its initialisation
checks only XCR0, missing the CET components managed by IA32_XSS.

I compared five builds on the same v10.0.16 baseline:

  A  Stock QEMU runtime
  B  A + CET state enumeration
  C  B + CR4.CET handling
  D  C + KVM CET register save/restore
  E  D + CET VMState support

The host ran Linux 6.19.9-1-t2-noble (microcode 0x11b). The diskless
guest ran Linux 6.8.0-106-generic with 2 vCPUs, 384 MiB of RAM and a
custom initramfs. In all five SHSTK boot runs on A, init[1] faulted
with error 0x44 at the same ret instruction in __clock_nanosleep
(IP 0x46875c). This reproducer uses a custom init, not systemd, so I
cannot confirm that every field incident had the same cause.

Results (passed/total, "-" means not tested):

                                   A       B       C       D       E
  Boots with SHSTK active        0/5     5/5     5/5     5/5     5/5
  CET_USER enumeration          0/12   12/12   12/12   12/12   12/12
  CPUID qtest                   FAIL   43/43   43/43   43/43   43/43
  Migration, mostly idle           -     1/1     1/1     1/1     1/1
  Migration, sustained load        -     0/3     0/3     0/3     3/3

The 12 CPUID samples per build covered two machine types and two CPU
configurations, repeated three times with migratable=off. I added the
same CPUID qtest to all five builds. On A, the new XSS assertion
failed and the CPUID test binary aborted. I have sent that test to
qemu-devel separately.

The migration tests above used two instances of the same build on
one host, with -cpu host,migratable=off,invtsc=off. Under sustained
load, the source reported completion in every run, but the guest
workers' checks failed on the destination in all three runs each
for B, C and D. E passed all three runs and one additional run after
120 seconds of sustained load. D and E differ only in the VMState
handling in target/i386/machine.c.

One compatibility issue remains. In a separate run using the same
source changes as E, I migrated to unpatched v10.0.16 with CET state
active. The destination failed to restore IA32_XSS (MSR 0xda0) to
0x800. I do not think this should be solved by silently dropping state.

I have not tested heterogeneous hosts, TCG, nested virtualisation,
snapshots, older kernels without the KVM single-register API, or the
Ubuntu-specific pc-q35-noble machine type.

I used AI assistance for the backport and testing. I have tracked the
upstream commits and authors, including e46dcef1d0 (XSAVE support),
b775eff300 (guest SSP save/restore) and 93608c99bd (CET VMState).
A formal series would preserve the original authorship and reference
the upstream commits.

I have two questions:

1. Would stable-10.0 consider a backport with CET state support, or
   would you prefer a narrower fix that avoids exposing SHSTK without
   the corresponding state?

2. How would you like compatibility with older machine types and
   unpatched migration peers handled? Would you prefer a versioned
   compatibility switch, a migration blocker for incompatible
   configurations, or another approach?

I am happy to run further tests and submit a properly split series
if there is interest. No patches are attached.

Thanks and regards,
koazy
koazy271@gmail.com

