Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4929C606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=Ir9tD568
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg9nr-0003EH-KI; Tue, 22 Dec 2026 19:01:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dg@treblig.org>) id 1xg9nk-000396-B0
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 19:01:54 -0500
Received: from mx.treblig.org ([2a00:1098:5b::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dg@treblig.org>) id 1xg9ng-0008Gt-7M
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 19:01:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
 ; s=bytemarkmx;
 h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
 :Subject; bh=LxX7QN9zGRpfe5xT5gYJLtsXIoC4gQUKBHY0ySkTjx4=; b=Ir9tD568ebdTSghO
 2w/sB/QwYanC1bAFpr6fFLsr0O4CrI8RbcOfgnAKe7/AmV2X/KOxCh99R7VqK2GB1qHHa3uz9V3JT
 Js7/ul1RGqIWeUSEwYA278QnS4mU0F0wCwH19LgWowodM3DsDmNZ3Z7xPjER9/y983/T1FMz341IQ
 AdKJ2DtBbmpqzfUKPMIWGOIsFLkSTgKvbWBR74SdgqY0BZZZrLbgdAST22GWtLa/yj//Ak9FXXZG7
 gojX+eOAPMHCQ4cUKJHiNsypetLFgDHfTHvYaudr4zKeirxZ5DCGnwBS4jiLSp1OORkbEy3vax3Dm
 oOWvyeLavZ9xXBc4EA==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
 (envelope-from <dg@treblig.org>) id 1xg9na-00000002Pvl-22tj;
 Wed, 23 Dec 2026 00:01:42 +0000
Date: Wed, 23 Dec 2026 00:01:42 +0000
From: "Dr. David Alan Gilbert" <dave@treblig.org>
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org, Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>,
 Markus Armbruster <armbru@redhat.com>,
 Thomas Huth <th.huth+qemu@posteo.eu>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 Daniel =?iso-8859-1?Q?P=2E_Berrang=E9?= <berrange@redhat.com>
Subject: Re: [PATCH v4 17/18] net/slirp: report why a hostfwd_remove rule is
 invalid
Message-ID: <aysPZmLcv6XxTwUs@gallifrey>
References: <20261222-adrianf-netdev-user-hostfwd-v4-0-77945ac042d8@siemens.com>
 <20261222-adrianf-netdev-user-hostfwd-v4-17-77945ac042d8@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20261222-adrianf-netdev-user-hostfwd-v4-17-77945ac042d8@siemens.com>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.122+deb13-amd64 (x86_64)
X-Uptime: 00:01:03 up 6 days, 7:46, 2 users, load average: 0.18, 0.08, 0.02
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
> Print a reason why a hostfwd_remove rule is invalid, like hostfwd_add
> does.
> 
> Suggested-by: Dr. David Alan Gilbert <dave@treblig.org>
> AI-used-for: code
> Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>

Thanks!  I really hate it when things give a generic parse error
and leave it up to you to figure out what it's objecting to.

Acked-by: Dr. David Alan Gilbert <dave@treblig.org>

> ---
>  net/slirp.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/net/slirp.c b/net/slirp.c
> index 347ce4c39f..0885b0ad3d 100644
> --- a/net/slirp.c
> +++ b/net/slirp.c
> @@ -1278,6 +1278,7 @@ void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
>      int err;
>      char buf[256];
>      const char *src_str, *p;
> +    const char *fail_reason;
>      SlirpState *s;
>      const char *arg1 = qdict_get_str(qdict, "arg1");
>      const char *arg2 = qdict_get_try_str(qdict, "arg2");
> @@ -1295,6 +1296,7 @@ void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
>  
>      p = src_str;
>      if (!p || get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
> +        fail_reason = "No : separators";
>          goto fail_syntax;
>      }
>  
> @@ -1312,25 +1314,30 @@ void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
>      }
>  #endif
>      else {
> +        fail_reason = "Bad protocol name";
>          goto fail_syntax;
>      }
>  
>      if (host->type == SOCKET_ADDRESS_TYPE_UNIX) {
>          if (p[0] == '\0') {
> +            fail_reason = "Missing unix socket path";
>              goto fail_syntax;
>          }
>          host->u.q_unix.path = g_strdup(p);
>      } else {
>          if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
> +            fail_reason = "Missing : separator";
>              goto fail_syntax;
>          }
>          if (buf[0] != '\0' && !inet_aton(buf, &addr)) {
> +            fail_reason = "Bad host address";
>              goto fail_syntax;
>          }
>          host->u.inet.host = g_strdup(buf);
>  
>          if (qemu_strtoi(p, NULL, 10, &host_port) ||
>              host_port < 0 || host_port > 65535) {
> +            fail_reason = "Bad host port";
>              goto fail_syntax;
>          }
>          host->u.inet.port = g_strdup_printf("%d", host_port);
> @@ -1343,7 +1350,7 @@ void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
>      return;
>  
>   fail_syntax:
> -    monitor_hmp_printf(hmp, "invalid format\n");
> +    monitor_hmp_printf(hmp, "invalid format (%s)\n", fail_reason);
>  }
>  
>  void hmp_hostfwd_add(MonitorHMP *hmp, const QDict *qdict)
> 
> -- 
> 2.56.1
> 
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/

