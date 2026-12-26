Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75095606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=nWXeLomx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhQTl-00071Y-61; Sat, 26 Dec 2026 07:02:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xhQTe-00071K-Aq
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 07:02:22 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xhQTc-0004Nm-0k
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 07:02:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798286476; bh=qLHBlkTnJTXl7JPsYfV+5x+5xvkA2Ih+CypEnizUKlg=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=nWXeLomxl/u+tOVfnCS+R6HKJMoc/guPOgHDjQT96/p4SanfTBtF5AnS3aU3I3jy8
 dO5YAUStQeEwvqm0sD1IQ+GzLLhlnlcBzsGZYgqwxLx7vYRlL3oDABzLRaMPeWMn+r
 /nISOh0e5G3dCt8NwgwaacLngh61vNII1hpcX2ao=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Sat, 26 Dec 2026 13:01:16 +0100 (CET)
X-EA-Auth: J+2z7twdnPh8Fv3mt6oZA/QU0LDW2fb/hUeD5xT84Y6omsaeWA4BWN82K3bD39iay2Rb6TQ31WQK25oaBH7xVosMHVqoznFa
Message-ID: <8171b862-55f8-4b72-9c2d-61efaeab4d0d@mailo.com>
Date: Sat, 26 Dec 2026 13:01:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/11] target/hexagon: don't use HVX on a core that has
 none
Content-Language: en-US
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Fabiano Rosas <farosas@suse.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261225005615.1686630-1-brian.cain@oss.qualcomm.com>
 <20261225005615.1686630-2-brian.cain@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261225005615.1686630-2-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25/12/26 01:56, Brian Cain wrote:
> hexagon_dump() dereferenced the vector registers of a core without HVX
> contexts, which crashed QEMU on "info registers".  Skip them there, in
> the gdbstub's HVX group and in the SSR.XE/XA context checks for such a
> core, and report the HVX hwcap only from v60 on.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>   linux-user/hexagon/elfload.c |  6 ++++--
>   target/hexagon/cpu.c         | 19 +++++++++++++++----
>   target/hexagon/cpu_helper.c  |  2 +-
>   3 files changed, 20 insertions(+), 7 deletions(-)


> +static bool hexagon_cpu_has_hvx(HexagonCPU *cpu)
> +{
> +#ifdef CONFIG_USER_ONLY
> +    return cpu->cfg.hex_def->hex_version >= HEX_VER_V60;
> +#else
> +    return cpu->hvx_ctx[0];
> +#endif
> +}


> diff --git a/target/hexagon/cpu_helper.c b/target/hexagon/cpu_helper.c
> index ff9a76d4844..a06ff30ab75 100644
> --- a/target/hexagon/cpu_helper.c
> +++ b/target/hexagon/cpu_helper.c
> @@ -476,7 +476,7 @@ void hexagon_modify_ssr(CPUHexagonState *env, uint32_t new, uint32_t old)
>       bool xa_changed = GET_SSR_FIELD(SSR_XA, new) != GET_SSR_FIELD(SSR_XA, old);
>       bool xe_changed = GET_SSR_FIELD(SSR_XE, new) != GET_SSR_FIELD(SSR_XE, old);
>   
> -    if (xa_changed || xe_changed) {
> +    if (env_archcpu(env)->hvx_ctx[0] && (xa_changed || xe_changed)) {

        if (hexagon_cpu_has_hvx(...) && ...) {

>           unsigned idx = xa_changed
>               ? hexagon_hvx_select_context(env, new)
>               : hexagon_hvx_context_index(env_archcpu(env),




