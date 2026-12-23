Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259C6606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=m+4pWq4m
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg9xs-0005T2-93; Tue, 22 Dec 2026 19:12:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dg@treblig.org>) id 1xg9xl-0005RW-Ks
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 19:12:15 -0500
Received: from mx.treblig.org ([2a00:1098:5b::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dg@treblig.org>) id 1xg9xj-0004Le-DR
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 19:12:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
 ; s=bytemarkmx;
 h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
 :Subject; bh=PqkNH9Uu0O5Xe0nAAHWc9SOkhzqt3pEogff/S8PdmlY=; b=m+4pWq4mGZx9eFn/
 bxnAz6C9sXQM2cnvHQRRDgGUfk0O/Zou2ipU3muJ/NGRqATr51rB3CQPOV/gqnLl7ZBUCib5KH1ON
 7AmiA5sV4SXZdR9u/f3ZZdrX6JtKKiwp42uIAs+uBLzHwgs09iRRTXXp528Wu2RR/Qx6B4pRsJL5n
 PK1sRvUBNjPwAWBquGsfL2tnGPEUkn+/gc31hUF5EL3Tnq+MhbiCdwvy/8H7VzD8H/gTV4CpD7IlQ
 7Fi2RsSKFty+L8AFco1AG4ihn/zv1RyjQ3kkblKz/dcFnDwe3z1NmCScY+kAk8jbTxcXx4qAVrpl5
 c1l3khrrChBj8/ntQw==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
 (envelope-from <dg@treblig.org>) id 1xg9xf-00000002PxD-1Xav;
 Wed, 23 Dec 2026 00:12:07 +0000
Date: Wed, 23 Dec 2026 00:12:07 +0000
From: "Dr. David Alan Gilbert" <dave@treblig.org>
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org, Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>,
 Markus Armbruster <armbru@redhat.com>,
 Thomas Huth <th.huth+qemu@posteo.eu>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 Daniel =?iso-8859-1?Q?P=2E_Berrang=E9?= <berrange@redhat.com>
Subject: Re: [PATCH v4 15/18] hostfwd: fix syntax description for unix host
 forwarding rules
Message-ID: <aysR127CjO5yFEiz@gallifrey>
References: <20261222-adrianf-netdev-user-hostfwd-v4-0-77945ac042d8@siemens.com>
 <20261222-adrianf-netdev-user-hostfwd-v4-15-77945ac042d8@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20261222-adrianf-netdev-user-hostfwd-v4-15-77945ac042d8@siemens.com>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.122+deb13-amd64 (x86_64)
X-Uptime: 00:10:57 up 6 days, 7:55, 2 users, load average: 0.00, 0.00, 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)
Received-SPF: pass client-ip=2a00:1098:5b::1; envelope-from=dg@treblig.org;
 helo=mx.treblig.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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

* Adrian Freihofer (adrian.freihofer@siemens.com) wrote:
> Commit 6d10e02131 ("Add a feature for mapping a host unix socket to a
> guest tcp socket") described the hostfwd_add and -netdev user,hostfwd=
> syntax as "[tcp|udp|unix]:[[hostaddr]:hostport|hostpath]". This syntax
> suggests that you can have tcp:hostpath, which is not allowed.
> 
> Change this to a syntax which clearly separates TCP/UDP rules from UNIX
> rules:
>    ([tcp|udp]:[hostaddr]:hostport|unix:hostpath)-[guestaddr]:guestport
> 
> Also mention UNIX in the hostfwd_add documentation.
> 
> No functional change: params is only used for help printing, the rest
> is documentation.
> 
> Suggested-by: Dr. David Alan Gilbert <dave@treblig.org>
> AI-used-for: docs
> Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
> ---
>  hmp-commands.hx | 4 ++--
>  qemu-options.hx | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/hmp-commands.hx b/hmp-commands.hx
> index f0b8d8914c..575436ea74 100644
> --- a/hmp-commands.hx
> +++ b/hmp-commands.hx
> @@ -1378,14 +1378,14 @@ ERST
>      {
>          .name       = "hostfwd_add",
>          .args_type  = "arg1:s,arg2:s?",
> -        .params     = "[netdev_id] [tcp|udp|unix]:[[hostaddr]:hostport|hostpath]-[guestaddr]:guestport",
> +        .params     = "[netdev_id] ([tcp|udp]:[hostaddr]:hostport|unix:hostpath)-[guestaddr]:guestport",

Yep, thanks (I'm not sure your _remove is consistent?)

>          .help       = "redirect TCP, UDP or UNIX connections from host to guest (requires -net user)",
>          .cmd        = hmp_hostfwd_add,
>      },
>  #endif
>  SRST
>  ``hostfwd_add``
> -  Redirect TCP or UDP connections from host to guest (requires -net user).
> +  Redirect TCP, UDP or UNIX connections from host to guest (requires -net user).
>  ERST
>  
>  #ifdef CONFIG_SLIRP
> diff --git a/qemu-options.hx b/qemu-options.hx
> index 5fe9d73eaa..23d376fe77 100644
> --- a/qemu-options.hx
> +++ b/qemu-options.hx
> @@ -3490,7 +3490,7 @@ SRST
>  
>          Note that a SAMBA server must be installed on the host OS.
>  
> -    ``hostfwd=[tcp|udp|unix]:[[hostaddr]:hostport|hostpath]-[guestaddr]:guestport``
> +    ``hostfwd=([tcp|udp]:[hostaddr]:hostport|unix:hostpath)-[guestaddr]:guestport``

Probably OK, I'm less familiar with qemu-options than hmp-commands, just keep an eye out.

Acked-by: Dr. David Alan Gilbert <dave@treblig.org>


>          Redirect incoming TCP, UDP or UNIX connections to the host port
>          hostport to the guest IP address guestaddr on guest port
>          guestport. If guestaddr is not specified, its value is x.x.x.15
> 
> -- 
> 2.56.1
> 
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/

