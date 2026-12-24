Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2E1606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 20:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PbmCvvjZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kv0FxSER
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgpoQ-0002B3-2a; Thu, 24 Dec 2026 15:53:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgpoM-0002An-64
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 15:53:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgpoI-0003u5-Hz
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 15:53:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798145593;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=oRVmjFUpCPJvocj19g/j8fLtw1GHS1Q8Cxj+vqQ8Vgc=;
 b=PbmCvvjZIXUV6Q1ZRfA9OwP0ZhBWV238ki/coMJXf0Zit+MGwL2QciVT8h6gkWABTpp703
 9p7oqIsr4UGNk0XYV1hv/z1zdwJjjtq5WO1W20W4SJBnfCg2+fDWVDuBA2T3Lwh+BimcCO
 A8QMJ6W1+7WXMmDaCUgtelvCk9HqmFY=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-279-9U3WB7M4MKSYRjVJjNUcUg-1; Thu, 24 Dec 2026 20:53:11 +0000
X-MC-Unique: 9U3WB7M4MKSYRjVJjNUcUg-1
X-Mimecast-MFC-AGG-ID: 9U3WB7M4MKSYRjVJjNUcUg_1798145591
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9249fad1d57so49978566d6.3
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 12:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798145591; x=1798750391; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oRVmjFUpCPJvocj19g/j8fLtw1GHS1Q8Cxj+vqQ8Vgc=;
 b=kv0FxSER7qrT1MiShx2h2X22M3U81ETJCP9sUtzL7r2br38jV3cXd/KLo0UxJa0CIP
 Y+wCusCYppb3MvO8CPc5+5Izx7N2u0S8vhxVfqx+/rDvmHeAFdP4r4hZexKV5uFUsrMp
 EduhCOlavSljooFudpaLbgW+nsljubSVjMYyyRAvqcWkhQMieDvooo9l64p/5QY9nwuV
 rU5IavfTmWQ71/jllWPZjcSP/ny/hMK4W4xDzLVLYV2jEEqySgjrdOqe2mwsUuRdTISK
 IBHwwXRfol125Ir93C3GWKqwZLdJZ3yksHBWgG7Ji7Y0J52hbYuqjAdd2Zq3yKlNYWwT
 74lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798145591; x=1798750391;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oRVmjFUpCPJvocj19g/j8fLtw1GHS1Q8Cxj+vqQ8Vgc=;
 b=ELKThG53mR0Zc0kQVGQEJIhATeIHws3ChVSrVpGudeDkOQRsWPIChQZZWvvx/3NWTS
 nvsr/+0Q3tGME8GsaUodGcF9Na2jFcGfYtmRFttgsVNYkcWfXWqGgz7seVFAVNQf8ScK
 picYPPHaib/EMVvPnNn3X6u+zml/lmRxBY+ALls2XqWCDqr7+HeqtTXSjqV70yKFsFB7
 u3FrgtaLK3O4MN2uX/ZHxlTi+MyGmfAyOTOmRqef+Hx55g8gOYOyrwX2e/eBtyp1tfTl
 CNRiSL5Lz0XJAqYnA7Lo9cysjxdYiG5lt08q8UUFkL23Wfdkwp6JBSvWhmFUdHcXQ0S2
 eecQ==
X-Gm-Message-State: AB4q+uFQKAWSTlyHTFGKT+Gyz6cIsPZeVpw5ELvZxt+hZB819hQb7Cu7
 pp7GRq52kuKmIG/PKGh5tDVse+gFYAbbG2CSZoiG/DJXBUFRdm9TCpmlmAFLYiLM3wV49WyZndG
 hRAVzfNA366k/99EJTpIihVi0ZktLrFGV+bXuSDs7KMKjtdLiw1ai+nEY
X-Gm-Gg: AZFdTZeFEH5/o9YgoRip6fhXCtnXfG3XL4kNRuBvGbkQOEdGtJDX5XaPJbQ+m4oWugy
 Z21CUsFxO4uAgRLegrm2bErWh0z6dKuuqZk1ApXoBJ5z24yrh1IoAN8khcF75/pR/GYkh103Hmo
 xXMes7JHhfBjfCSDll1DSWJXT31FrvVyu9lOjmKf09KuhS3yLgSL7YYBOAiTT4ecM+wYVzf9us/
 sTx78F3B/NKkXZZ68vZWi+TIaausIA50jbJ8ets2W2KlGnHo9HVtDGqovf8Vo0WsI3o9FA0200v
 Zwx0fUHN2NF7NMfbYUjyROL4vI1xVdsBRysXTXBL8L76zVs7SB7FWzH7PtJx1yBU5hnMIN1IjYI
 uAC8InwVsrJAPTQgfIJTQ1hI4jmrEAj2jx5QtJVJJKGn3E88xpxVme+0=
X-Received: by 2002:a05:622a:8729:b0:536:e28:c6a2 with SMTP id
 d75a77b69052e-5608f499e4fmr160205201cf.76.1798145590479; 
 Thu, 24 Dec 2026 12:53:10 -0800 (PST)
X-Received: by 2002:a05:622a:8729:b0:536:e28:c6a2 with SMTP id
 d75a77b69052e-5608f499e4fmr160204891cf.76.1798145589931; 
 Thu, 24 Dec 2026 12:53:09 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a42bb6csm149024941cf.0.2026.12.24.12.53.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 12:53:09 -0800 (PST)
Date: Thu, 24 Dec 2026 15:53:08 -0500
From: Peter Xu <peterx@redhat.com>
To: Dongli Zhang <dongli.zhang@oracle.com>
Cc: qemu-devel@nongnu.org, david@kernel.org, imammedo@redhat.com,
 maciej.szmigiero@oracle.com, farosas@suse.de, mark.kanda@oracle.com,
 bchaney@akamai.com, pierrick.bouvier@oss.qualcomm.com,
 alex@shazbot.org, clg@redhat.com, yi.l.liu@intel.com,
 eric.auger@redhat.com, zhenzhong.duan@intel.com, mst@redhat.com,
 cohuck@redhat.com, pbonzini@redhat.com, armbru@redhat.com,
 eblake@redhat.com
Subject: Re: [PATCH 05/21] migration/cpr-luo: require a non-null machine UUID
Message-ID: <ay2GNCoUHLuFEUyq@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261012235727.398133-1-dongli.zhang@oracle.com>
 <20261012235727.398133-6-dongli.zhang@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261012235727.398133-6-dongli.zhang@oracle.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.435,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 12, 2026 at 11:56:01PM +0000, Dongli Zhang wrote:
> As we are going to use the QEMU machine UUID to identify a LUO session,
> reject cpr-luo when the machine UUID is not explicitly set or is the nil
> UUID.
> 
> Validate this when cpr-luo mode is selected and also immediately before
> starting migration.
> 
> (qemu) migrate_set_parameter mode cpr-luo
> Error: cpr-luo requires a non-null machine UUID
> 
> So far, this commit has no effect because migrate_mode_is_cpr() does not
> include cpr-luo. Add cpr-luo to migrate_mode_is_cpr() in a later commit,
> when cpr-luo is fully supported.
> 
> Signed-off-by: Dongli Zhang <dongli.zhang@oracle.com>
> ---
> There is a duplicate check for cpr-exec mode. I may remove it and send the
> change as an independent patchset.
> 
>  include/system/system.h | 2 ++
>  migration/migration.c   | 6 ++++++
>  migration/options.c     | 6 ++++++
>  system/globals.c        | 5 +++++
>  4 files changed, 19 insertions(+)
> 
> diff --git a/include/system/system.h b/include/system/system.h
> index 03a2d0e900..bd3fd24cbc 100644
> --- a/include/system/system.h
> +++ b/include/system/system.h
> @@ -13,6 +13,8 @@ extern const char *qemu_name;
>  extern QemuUUID qemu_uuid;
>  extern bool qemu_uuid_set;
>  
> +bool qemu_machine_uuid_is_set(void);
> +
>  const char *qemu_get_vm_name(void);
>  
>  /* Exit notifiers will run with BQL held. */
> diff --git a/migration/migration.c b/migration/migration.c
> index fab7949fe1..6a51f212ca 100644
> --- a/migration/migration.c
> +++ b/migration/migration.c
> @@ -2090,6 +2090,12 @@ static bool migrate_prepare(MigrationState *s, bool resume, Error **errp)
>              error_setg(errp, "Parameter 'cpr-exec-command' required for cpr-exec");
>              return false;
>          }
> +
> +        if (migrate_mode() == MIG_MODE_CPR_LUO &&
> +            !qemu_machine_uuid_is_set()) {
> +            error_setg(errp, "cpr-luo requires a non-null machine UUID");
> +            return false;
> +        }

Firstly, if below check works (UUID is never dynamically set), then this
one is redundant and dead code, needs removal on its own.

The other more general question is, is it a good idea to build the session
id based on guest uuid.  I believe guest uuid is visible to the guest, it
means the guest can see some global resource of the host...

If we make this session ID explicitly set by QMP migration parameter it
might be easier, then remove dependency of qemu uuid altogether.

>      }
>  
>      if (migrate_init(s, errp)) {
> diff --git a/migration/options.c b/migration/options.c
> index 46d040fc3f..7d3504a100 100644
> --- a/migration/options.c
> +++ b/migration/options.c
> @@ -27,6 +27,7 @@
>  #include "qobject/qdict.h"
>  #include "qobject/qnull.h"
>  #include "system/runstate.h"
> +#include "system/system.h"
>  #include "migration/colo.h"
>  #include "migration/cpr.h"
>  #include "migration/misc.h"
> @@ -1402,6 +1403,11 @@ bool migrate_params_check(MigrationParameters *params, Error **errp)
>          return false;
>      }
>  
> +    if (params->mode == MIG_MODE_CPR_LUO && !qemu_machine_uuid_is_set()) {
> +        error_setg(errp, "cpr-luo requires a non-null machine UUID");
> +        return false;
> +    }
> +
>      return true;
>  }
>  
> diff --git a/system/globals.c b/system/globals.c
> index 34fd3ce9c7..d57011d168 100644
> --- a/system/globals.c
> +++ b/system/globals.c
> @@ -67,6 +67,11 @@ int only_migratable; /* turn it off unless user states otherwise */
>  QemuUUID qemu_uuid;
>  bool qemu_uuid_set;
>  
> +bool qemu_machine_uuid_is_set(void)
> +{
> +    return qemu_uuid_set && !qemu_uuid_is_null(&qemu_uuid);
> +}
> +
>  uint32_t xen_domid;
>  enum xen_mode xen_mode = XEN_DISABLED;
>  bool xen_domid_restrict;
> -- 
> 2.43.5
> 

-- 
Peter Xu

