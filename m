Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C59606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vo+rtaZL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rF5VnLb4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgqOH-0006sY-Hy; Thu, 24 Dec 2026 16:30:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgqO2-0006jb-9y
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 16:30:13 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgqNx-0000cs-MO
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 16:30:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798147804;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=yRREImj/wXSySTbcPpXOk4QCL/4JGefXEfMJUmLhdYA=;
 b=Vo+rtaZLSux1a4GqwD7m4XnRuRjAKeyakq19QR4Ts8mS9yyeTuW9R7iZAJReFO+oY6EGsS
 ns1DkJ5b/0FwYeAqRpWpmUkVJYSpHohOJKhNB8fUn+DCw4b9mli0LjfkZmgTzxtE2UYe7X
 RxYvcyn6OmA8YdgBYPfp6KOMOEhR+gk=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-479-_vUZyPGxOQuOuSwdi6HrAg-1; Thu, 24 Dec 2026 21:30:02 +0000
X-MC-Unique: _vUZyPGxOQuOuSwdi6HrAg-1
X-Mimecast-MFC-AGG-ID: _vUZyPGxOQuOuSwdi6HrAg_1798147802
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-953314b4437so610056585a.3
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 13:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798147802; x=1798752602; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yRREImj/wXSySTbcPpXOk4QCL/4JGefXEfMJUmLhdYA=;
 b=rF5VnLb4ABR48ZFPtwg01r8fZ5idTwHBAqOxiZFSkbyyWebAA9FPK5cpUemLiQ5ClG
 BEtFpGh8fEeYjJD27sAgGN0Jv3KPRg2mWJtFZ/p3z/uzCIeC36Rl4crWjOsBSdUfNVDO
 EW3hXv6HmuKgsJVdzSAvalsJG0bLdo791K+vHzS7XHUGD5+ls4HYXdInu9eqRaTo5ISP
 1oIUBJ0K3yEKiIX+gB4dQ41y9lXglokHut2DhlioPKB9jzz86U13QEDVDsRfi1d4In4h
 0tdGCFEyAjdrJunPU99wMbFsjNfoMkrvLWeH9PHf1a3yJy0pvmiVrBJKcMsyAVcBSCD9
 vaNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798147802; x=1798752602;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yRREImj/wXSySTbcPpXOk4QCL/4JGefXEfMJUmLhdYA=;
 b=XEw/Wa0Na2KZjOZ2+18TIO+msKlAButGl/pqAFoiNmk0qir7dS6ipkbmOizHS2Z3I3
 NmRqyRfEDxbpSJ/rjhEUQhuIwBfu3KoxKjWvTXiJRqb7JmcOfohSefHpGJT4FXOwC1db
 Jjh6WhDCBTh3zvTrr+ewJ/cNw3ApTyTBNICS0fV5A6kMKOg5gRINYDEUJqCPdpT0LJou
 jdN+KXOP4w3bcsyiSqT42shbzpRIZh9fp2PaXsxBYsYsO2xD2eUpxx+LXByKXqksYsu5
 jFmHLqb3Ulfj3Qy4U+XyoopyjkSF3g7PRLbDD1Jrsc0ZN7phSP+J7qfGo+UQf+AX9VaC
 C4wA==
X-Gm-Message-State: AB4q+uHiBxYR1iSHRhY1rSCORuQQUr19ZvmJ8huAfYgPTlUVrMHh29Wt
 Hrj05nZ76j1g7JqtqqlL3s0rAWei44z8ocWFCwRhpwKwrTq38XWeJapV1wVrNotECpVCZi4p3rg
 cq8AjUtLmyrrV0TCMTBtTHp9kN02gx/oWoHJC34XjweleafFwxnLb0npi
X-Gm-Gg: AZFdTZddJSGlju87JvOcAQzUFDONRa4KnBm+9k2h1pFE5KleFjOoT5TwbarSrOGUcda
 sRsBAeN4SzuX+8qfFzm3PCnTPlQxAF24Sp19vupEaXRppO1N+LbxRqRSS183GIKew29S4xfwmaa
 h1vmhmzSqNsY1hJ20AlllIrP5AO4jxMcQrpw5p4dKsbtjnJs8BBZC+8V2iNoEUn0w3iCWqmiDod
 XPiJnj2hV626KgxjH69gbgJCU1ZQ0t5EeKktsbYT2UZOtedmOGw83+N+Yd4S93CXGgBMVDql78V
 hgCGjfn5BC+oquU/piHRXN6YxKysF1KlUZOviMcfKZinh2r27Xx8198qJ9P/oGXLdGr0odMrmDi
 ZcvxFPpp4tPvHvg22VmGSD54Gy0mNQCZ0oaGnsP2wa6oubGzLmrBzKqk=
X-Received: by 2002:a05:620a:4109:b0:949:75de:b222 with SMTP id
 af79cd13be357-9562b3666afmr1867192485a.26.1798147801828; 
 Thu, 24 Dec 2026 13:30:01 -0800 (PST)
X-Received: by 2002:a05:620a:4109:b0:949:75de:b222 with SMTP id
 af79cd13be357-9562b3666afmr1867185585a.26.1798147800969; 
 Thu, 24 Dec 2026 13:30:00 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95323cac1a0sm1221414085a.37.2026.12.24.13.30.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 13:30:00 -0800 (PST)
Date: Thu, 24 Dec 2026 16:29:59 -0500
From: Peter Xu <peterx@redhat.com>
To: Dongli Zhang <dongli.zhang@oracle.com>
Cc: qemu-devel@nongnu.org, david@kernel.org, imammedo@redhat.com,
 maciej.szmigiero@oracle.com, farosas@suse.de, mark.kanda@oracle.com,
 bchaney@akamai.com, pierrick.bouvier@oss.qualcomm.com,
 alex@shazbot.org, clg@redhat.com, yi.l.liu@intel.com,
 eric.auger@redhat.com, zhenzhong.duan@intel.com, mst@redhat.com,
 cohuck@redhat.com, pbonzini@redhat.com, armbru@redhat.com,
 eblake@redhat.com
Subject: Re: [PATCH 16/21] migration/cpr-luo: enable cpr-luo mode for target
 side retrieval
Message-ID: <ay2O11L2Bk_jAm8-@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261012235727.398133-1-dongli.zhang@oracle.com>
 <20261012235727.398133-17-dongli.zhang@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261012235727.398133-17-dongli.zhang@oracle.com>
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

On Mon, Oct 12, 2026 at 11:56:12PM +0000, Dongli Zhang wrote:
> As with cpr-exec and cpr-transfer, call the cpr-luo APIs to retrieve the
> LUO session and its state memfd before device creation. After loading the
> LUO CPR state, retrieve the preserved file descriptors by token.
> 
> Finish the LUO session after the incoming migration successfully loads.
> 
> Accept "-incoming cpr-luo:defer" for deferred incoming migration and
> "-incoming cpr-luo:<URI>" to start an incoming migration immediately.
> 
> Signed-off-by: Dongli Zhang <dongli.zhang@oracle.com>
> ---
> The mode management in existing code may need cleanup. There are
> duplicate cpr_set_incoming_mode(). There are unnecessary call of
> migrate_mode().
> 
>  include/migration/cpr.h  |  2 ++
>  migration/cpr-luo-stub.c | 10 ++++++++++
>  migration/cpr-luo.c      | 35 +++++++++++++++++++++++++++++++++++
>  migration/cpr.c          | 24 ++++++++++++++++++++----
>  migration/migration.c    |  2 ++
>  system/vl.c              |  9 +++++++++
>  6 files changed, 78 insertions(+), 4 deletions(-)
> 
> diff --git a/include/migration/cpr.h b/include/migration/cpr.h
> index 62426bd3e0..96529ab3a1 100644
> --- a/include/migration/cpr.h
> +++ b/include/migration/cpr.h
> @@ -95,5 +95,7 @@ bool cpr_luo_persist_state(int session_fd, QEMUFile *f, Error **errp);
>  bool cpr_luo_preserve_fds(Error **errp);
>  bool cpr_luo_retrieve_fds(Error **errp);
>  bool cpr_luo_save(QEMUFile *f, Error **errp);
> +QEMUFile *cpr_luo_load(Error **errp);
> +void cpr_luo_incoming_finish(void);
>  void cpr_luo_abort(void);
>  #endif
> diff --git a/migration/cpr-luo-stub.c b/migration/cpr-luo-stub.c
> index 04a5bd816a..22a7037c20 100644
> --- a/migration/cpr-luo-stub.c
> +++ b/migration/cpr-luo-stub.c
> @@ -59,6 +59,16 @@ bool cpr_luo_save(QEMUFile *f, Error **errp)
>      return cpr_luo_unsupported(errp);
>  }
>  
> +QEMUFile *cpr_luo_load(Error **errp)
> +{
> +    cpr_luo_unsupported(errp);
> +    return NULL;
> +}
> +
> +void cpr_luo_incoming_finish(void)
> +{
> +}
> +
>  void cpr_luo_abort(void)
>  {
>  }
> diff --git a/migration/cpr-luo.c b/migration/cpr-luo.c
> index 1d112e7865..d9aba3bfc5 100644
> --- a/migration/cpr-luo.c
> +++ b/migration/cpr-luo.c
> @@ -261,6 +261,41 @@ fail:
>      return false;
>  }
>  
> +QEMUFile *cpr_luo_load(Error **errp)
> +{
> +    char name[LIVEUPDATE_SESSION_NAME_LENGTH];
> +    int session_fd;
> +
> +    if (!cpr_luo_session_name(name, errp)) {
> +        return NULL;
> +    }
> +
> +    session_fd = cpr_luo_retrieve_session(name, errp);
> +    if (session_fd < 0) {
> +        return NULL;
> +    }
> +
> +    cpr_state.luo_session_fd = session_fd;
> +    return cpr_luo_input(session_fd, errp);
> +}
> +
> +void cpr_luo_incoming_finish(void)
> +{
> +    struct liveupdate_session_finish finish = { .size = sizeof(finish) };
> +    int session_fd = cpr_state.luo_session_fd;
> +
> +    if (cpr_get_incoming_mode() != MIG_MODE_CPR_LUO || session_fd < 0) {
> +        return;
> +    }
> +
> +    if (ioctl(session_fd, LIVEUPDATE_SESSION_FINISH, &finish) < 0) {
> +        warn_report("failed to finish LUO session: %s", strerror(errno));
> +    }
> +
> +    close(session_fd);
> +    cpr_state.luo_session_fd = -1;
> +}
> +
>  void cpr_luo_abort(void)
>  {
>      int session_fd = cpr_state.luo_session_fd;
> diff --git a/migration/cpr.c b/migration/cpr.c
> index b91f2fdcd7..fdbb684798 100644
> --- a/migration/cpr.c
> +++ b/migration/cpr.c
> @@ -391,11 +391,15 @@ bool cpr_state_load(MigrationChannel *channel, Error **errp)
>          mode = MIG_MODE_CPR_TRANSFER;
>          cpr_set_incoming_mode(mode);
>          f = cpr_transfer_input(channel, errp);
> +    } else if (cpr_get_incoming_mode() == MIG_MODE_CPR_LUO) {
> +        mode = MIG_MODE_CPR_LUO;
> +        f = cpr_luo_load(errp);
>      } else {
>          return true;
>      }
> +
>      if (!f) {
> -        return false;
> +        goto fail;
>      }
>  
>      trace_cpr_state_load(MigMode_str(mode));
> @@ -405,23 +409,28 @@ bool cpr_state_load(MigrationChannel *channel, Error **errp)
>      if (v != QEMU_CPR_FILE_MAGIC) {
>          error_setg(errp, "Not a migration stream (bad magic %x)", v);
>          qemu_fclose(f);
> -        return false;
> +        goto fail;
>      }
>      v = qemu_get_be32(f);
>      if (v != QEMU_CPR_FILE_VERSION) {
>          error_setg(errp, "Unsupported migration stream version %d", v);
>          qemu_fclose(f);
> -        return false;
> +        goto fail;
>      }
>  
>      if (!vmstate_load_vmsd(f, cpr_state_vmsd(mode), &cpr_state, 1, errp)) {
>          qemu_fclose(f);
> -        return false;
> +        goto fail;
>      }
>  
>      if (migrate_mode() == MIG_MODE_CPR_EXEC) {
>          /* Set cloexec to prevent fd leaks from fork until the next cpr-exec */
>          cpr_exec_unpreserve_fds();
> +    } else if (mode == MIG_MODE_CPR_LUO) {
> +        if (!cpr_luo_retrieve_fds(errp)) {
> +            qemu_fclose(f);
> +            goto fail;
> +        }
>      }
>  
>      /*
> @@ -431,6 +440,13 @@ bool cpr_state_load(MigrationChannel *channel, Error **errp)
>      cpr_state_file = f;
>  
>      return true;
> +
> +fail:
> +    if (mode == MIG_MODE_CPR_LUO) {
> +        cpr_luo_abort();
> +    }
> +
> +    return false;
>  }
>  
>  void cpr_state_close(void)
> diff --git a/migration/migration.c b/migration/migration.c
> index c8055a1d98..7c2bb982a5 100644
> --- a/migration/migration.c
> +++ b/migration/migration.c
> @@ -687,6 +687,8 @@ static void process_incoming_migration_bh(void *opaque)
>  
>      dirty_bitmap_mig_before_vm_start();
>  
> +    cpr_luo_incoming_finish();
> +
>      if (runstate_is_live(migration_get_target_runstate())) {
>          if (autostart) {
>              /*
> diff --git a/system/vl.c b/system/vl.c
> index 468a9fc247..b40f4803e1 100644
> --- a/system/vl.c
> +++ b/system/vl.c
> @@ -1840,12 +1840,21 @@ static void incoming_option_parse(const char *str)
>  {
>      MigrationChannelType type = MIGRATION_CHANNEL_TYPE_MAIN;
>      MigrationChannel *channel;
> +    const char *uri;
>      Visitor *v;
>  
>      if (!strcmp(str, "defer")) {
>          channel = NULL;
>      } else if (migrate_is_uri(str)) {
>          migrate_uri_parse(str, &channel, &error_fatal);
> +    } else if (strstart(str, "cpr-luo:", &uri)) {

IMHO this is pretty ugly, adding more hack into qemu cmdline.

I wonder if we can stick with the CPR channel here too, even if you really
need no channel, but this session's token 1.

One thing we can do is adding a new transport to MigrationAddressType,
let's call it LUO_SESSION.  It only has a name.  Note: this will correlate
to my other UUID reply previously, so let's see if we can get rid of UUID.

When migration happens, we should migrate with two channels, the main
channel as usual a file, but cpr channel (for cpr-luo) should be a
transport LUO_SESSION, which includes the session name to be used.

Then on incoming side, use two channels two, reuse the cpr-channel, reuse
LUO_SESSION for channel type.  Then incoming side will know whenever the
CPR channel is LUO_SESSION type it must be a cpr-luo incoming migration
(cpr-transfer only use socket+unix).

Would that be much cleaner?

> +        cpr_set_incoming_mode(MIG_MODE_CPR_LUO);
> +        if (!strcmp(uri, "defer")) {
> +            channel = NULL;
> +            str = "defer";
> +        } else {
> +            migrate_uri_parse(uri, &channel, &error_fatal);
> +        }
>      } else {
>          v = qobject_input_visitor_new_str(str, "channel-type", &error_fatal);
>          visit_type_MigrationChannel(v, NULL, &channel, &error_fatal);
> -- 
> 2.43.5
> 

-- 
Peter Xu

