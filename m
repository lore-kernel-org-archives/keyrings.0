Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821121;
	b=dZpiooPdq3h6X+h2wrhu2wEiHj+IgQBV8Nx4EpvRRR4Q8H+JURhyk9fEZwRJ/5dHK0rI
	 +2AVTOobRbTEHbUL0JgDy8vDqwZVVwwKvrgRY4JoOYQpoj8WzltTC9ROl5LEaMOVrNecW
	 tC1AlEJ6omKEvvRjpstlMOvwQuoh1C9EjDg60vGrCeU9hHz5B0OVoGqsSec88+UGzAzRS
	 V0Ak/VQNqiNibPydhsQDg7EHF7J/XDG22KNHxCunVxqAvFmod3nlBoi/BsngEIaPWeap4
	 fnYLHWOx7rVHw/BJakfnHksS/gvYurWhJbqFLGP8tuHRmfnPWz6oMuxDkfS9H2JsHrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821121;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=Iv+XT2GdutSiISy9eMuv2TiSj0WLxb3wVDhtFKX1c9E=;
	b=WE9YlOx4glggwYRMRPEsSVwcAdo08q8ZfeKK8q8fp8kzpx0witXKgnoAG1qRPdXCfQY0
	 RyseCgUrlDwbyPA8Bdsm+Vt6dRcNzFiFIwS/9LAsx9LLASpn7gB3fjykYgBAtlLo48lZk
	 LWY2FY/2nKp/Kd6V24hTTGWVF78uC6WXHoMFp6JzVQiMD0bt8SI5aTMPwOTCKuYzfC+Vh
	 wD+oxX4qb3RZqVN3WbgKyoR5bqFLpZ/7O9IykyjlmcBrtteGgeuljlu9nQ8nbZbw4tkRa
	 L9anRTtSKSIQZOOm7e/zZcfCTLAWnCSC9GACI5vDSnvHzdH8xKQDCKlJFfyF/0CZFtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lIzIAKG7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UIMe8+v3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=nQXcMVMr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YEqGsjr1;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825CB606A32D
	for <keyrings@vger.kernel.org>; Wed,  9 Dec 2026 12:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 825CB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lIzIAKG7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UIMe8+v3;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=nQXcMVMr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YEqGsjr1
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id ED66B1F7FD;
	Wed,  9 Dec 2026 12:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796821113; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Iv+XT2GdutSiISy9eMuv2TiSj0WLxb3wVDhtFKX1c9E=;
	b=lIzIAKG7lr5p6B8uW/D/PPOgvwIeYj1GDjRaCTgIkxqFVqwNKUJGuHmIQRPWUvkTSHeBkN
	NXVOle9tr6sFKa7J9M+FLUvygx7nhJuTvmb8jQ7GNiPy1Js1hw1Rrex5b5dTtFMIU9L6FA
	jNHzRKmN9fKvycTxX9clHkaLHRgZBnQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796821113;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Iv+XT2GdutSiISy9eMuv2TiSj0WLxb3wVDhtFKX1c9E=;
	b=UIMe8+v32D5kVeDOzK0M0WvCUOvl1ibUzQ+Fwty1wBPtSMgMtnRcvw3IxBCW5k8puKeX42
	OzXkUOtQMwwKF+Bw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=nQXcMVMr;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=YEqGsjr1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796821112; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Iv+XT2GdutSiISy9eMuv2TiSj0WLxb3wVDhtFKX1c9E=;
	b=nQXcMVMrZ9ayZR0wcwfKvUkJ5KA10bHqoSE9RaSkecwJZbgpw7Tl2D3yAfgmvpDXKyA1jC
	9/CrzXgxBe7W1LVQ36ekq5qM9PJcqw6kSP/gffPip5T2C64nqPv55KTcj3hj6QyON+cj3G
	cDiSPkrGnW5quoVlvvCBnD1csFsO50E=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796821112;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Iv+XT2GdutSiISy9eMuv2TiSj0WLxb3wVDhtFKX1c9E=;
	b=YEqGsjr1ROoVSnsIVQtMAUArcBRG0570iRwPFaLXxxJ6zCryYschT6ldOoWLRbJSTEY8Lw
	Mws8NMlzClT6NGDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 67123134AB;
	Wed,  9 Dec 2026 12:58:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id UN0qEHhQGWsDXQAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 09 Dec 2026 12:58:32 +0000
Message-ID: <ef9366e9-40ae-46ae-8d33-8887927447ce@suse.de>
Date: Wed, 9 Dec 2026 13:58:31 +0100
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 09/15] nvmet-auth: parse dhchap key from configfs
 attribute
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-9-78b559207d47@kernel.org>
 <sashiko-outbox-256489@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-256489@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-5.10 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_SPAM(5.10)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	BAD_REP_POLICIES(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	R_DKIM_ALLOW(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -5.10
X-Spam-Level: 
X-Rspamd-Queue-Id: ED66B1F7FD

On 12/8/26 1:42 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] nvmet-auth: ERR_PTR dereference in nvmet_auth_update_key()
> - [High] nvmet-auth: unbalanced up_read() and unlocked key read in
>    configfs show
> - [Medium] nvmet-auth: nvmet_auth_update_key() returns error after
>    committing key
> - [Medium] nvmet-auth: key_revoke() in nvmet_auth_update_key() breaks
>    shared ctrl keys
> - [Low] nvmet-auth: configfs key show alters unset ABI and hides
>    vanished keys
> - [Low] nvmet-auth: nvmet_auth_update_key() revokes active key on serial
>    match
> --
> 
> commit cb79dde9c5c8b45139dca31490ca654cf14dc769
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvmet-auth: parse dhchap key from configfs attribute
> 
> This commit changes struct nvmet_host to store DH-HMAC-CHAP key serial
> numbers instead of raw secret strings, looking up the keys via key_lookup()
> when setting up controller authentication or reading the configfs attributes.
> 
>> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
>> index e1c60e5360a0d..bc645cccdd5cd 100644
>> --- a/drivers/nvme/target/auth.c
>> +++ b/drivers/nvme/target/auth.c
>> @@ -19,54 +19,79 @@
>>   
>>   #include "nvmet.h"
>>   
>> +static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
>> +				 struct key *new_key)
>> +{
>> +	key_serial_t old_key_id = 0, new_key_id = key_serial(new_key);
>> +	struct key *key = NULL;
>> +
>> +	if (set_ctrl) {
>> +		if (host->dhchap_ctrl_key) {
>> +			if (host->dhchap_ctrl_key == new_key_id) {
>> +				if (new_key)
>> +					key_revoke(new_key);
>> +				return 0;
>> +			}
>> +			old_key_id = host->dhchap_ctrl_key;
>> +		}
>> +		host->dhchap_ctrl_key = new_key_id;
>> +	} else {
>> +		if (host->dhchap_key) {
>> +			if (host->dhchap_key == new_key_id) {
>> +				if (new_key)
>> +					key_revoke(new_key);
>> +				return 0;
>> +			}
>> +			old_key_id = host->dhchap_key;
>> +		}
>> +		host->dhchap_key = new_key_id;
>> +	}
> 
> [Severity: Low]
> Should the equality branches skip key_revoke(new_key)?  Because serial
> numbers are unique among live keys, revoking new_key invalidates the exact
> key that host->dhchap_ctrl_key or host->dhchap_key continues to reference.
> If an unlinked old key's serial is later reused for a newly created key,
> this revokes the active key while returning 0, causing later authentication
> to fail with -EKEYREVOKED.
> 
Fixed with the next version.

>> +	if (!old_key_id)
>> +		return 0;
>> +
>> +	key = key_lookup(old_key_id);
>> +	if (IS_ERR(key)) {
>> +		pr_warn("%s: failed to lookup old %s key %08x\n", __func__,
>> +			set_ctrl ? "ctrl" : "host", key_serial(key));
> 
> [Severity: High]
> Does key_serial(key) dereference an ERR_PTR here?  key_serial() only checks
> for NULL, so passing ERR_PTR(-ENOKEY) dereferences key->serial instead of
> printing old_key_id.
> 
> Since nvmet_auth_set_key() drops its reference with key_put(key) after
> storing the serial, unlinking and garbage-collecting the old key makes
> key_lookup(old_key_id) fail, oopsing while nvmet_config_sem is held for
> writing.
> 
Fixed with the next version.

>> +		return PTR_ERR(key);
>> +	}
> 
> [Severity: Medium]
> Should this return 0 instead of PTR_ERR(key) when old_key_id is no longer in
> the keyring?  host->dhchap_ctrl_key or host->dhchap_key has already been
> updated to new_key_id, so returning -ENOKEY reports a configfs write failure
> to userspace even though the new key is already installed and active.
> 
Yes, that's probably a good idea.

>> +	pr_debug("%s: revoke %s key %08x\n", __func__,
>> +		 set_ctrl ? "ctrl" : "host", key_serial(key));
>> +	key_revoke(key);
>> +	key_put(key);
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Can calling key_revoke(key) here break active controllers that still use the
> old key?  nvmet_setup_auth() now installs the shared struct key from
> key_lookup() directly into ctrl->host_key and ctrl->ctrl_key, and
> key_revoke() immediately marks it revoked and clears its payload.
> 
> If an administrator rotates a key during an in-flight handshake, or a host
> authenticates an I/O queue (where nvmet_execute_auth_send() does not re-run
> nvmet_setup_auth()) before qid 0 re-authenticates, nvme_auth_transform_key()
> fails key_validate(key) with -EKEYREVOKED and tears down the controller via
> nvmet_ctrl_fatal_error().  Unlinking the old key from the keyring or
> deferring revocation until controller references drop would preserve the
> soft-state behavior documented in nvmet_host_dhchap_key_store().
> 
Yes, that is true. However, that is by design; we need to keep 
_existing_ authenticated connections (which we do), but new 
authentications need to use the new key. But I've changed the
key_revoke() to key_invalidate(), which does similar things but
does not clear out the payload.

> [ ... ]
> 
>> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
>> index ff3a8d74de599..c615c9a14b6c1 100644
>> --- a/drivers/nvme/target/configfs.c
>> +++ b/drivers/nvme/target/configfs.c
> 
> [ ... ]
> 
>> @@ -2234,15 +2235,28 @@ static struct config_group nvmet_ports_group;
>>   static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
>>   		char *page)
>>   {
>> -	char *dhchap_secret;
>> +	struct nvmet_host *host = to_host(item);
>> +	struct key *key;
>>   	ssize_t ret;
>>   
>>   	down_read(&nvmet_config_sem);
>> -	dhchap_secret = to_host(item)->dhchap_secret;
>> -	if (!dhchap_secret)
>> -		ret = sprintf(page, "\n");
>> -	else
>> -		ret = sprintf(page, "%s\n", dhchap_secret);
>> +	key = key_lookup(host->dhchap_key);
>> +	if (IS_ERR(key)) {
>> +		page[0] = '\0';
>> +		ret = 0;
>> +	} else {
> 
> [Severity: Low]
> Is this intended to change the output for an unset dhchap_key (and
> dhchap_ctrl_key in nvmet_host_dhchap_ctrl_key_show()) from "\n" to 0 bytes?
> Checking for !host->dhchap_key before key_lookup() would also avoid looking
> up serial 0 and would let vanished configured keys report "<invalid>\n"
> rather than looking unset while nvmet_setup_auth() still rejects connections.
> 
>> +		if (nvme_dhchap_validate_key(key))
>> +			ret = sprintf(page, "<invalid>\n");
>> +		else {
>> +			ret = key->type->read(key, page, PAGE_SIZE);
>> +			if (ret > 0) {
>> +				page[ret] = '\n';
>> +				ret++;
>> +			}
>> +		}
>> +		up_read(&key->sem);
>> +		key_put(key);
>> +	}
> 
Fixed in the next version.

> [Severity: High]
> Is this an unbalanced up_read(&key->sem) and an unlocked key->type->read()
> call (in both nvmet_host_dhchap_key_show() and
> nvmet_host_dhchap_ctrl_key_show())?
> 
> Neither key_lookup() nor nvme_dhchap_validate_key() returns with key->sem
> held, since nvme_dhchap_validate_key() releases key->sem before returning.
> Every read of a configured key attribute therefore underflows key->sem.count,
> causing any later down_write(&key->sem) such as key_revoke() to hang
> permanently while holding nvmet_config_sem.
> 
> Because key->sem is not held across key->type->read(), nvme_dhchap_psk_read()
> also calls user_key_payload_locked(key) without the lock and can race with
> concurrent revocation:
> 
> CPU0                              CPU1
> nvmet_host_dhchap_key_show()
>    nvme_dhchap_validate_key(key)
>      down_read(&key->sem)
>      up_read(&key->sem)
>                                    key_revoke(key)
>                                      down_write(&key->sem)
>                                      user_revoke(key)
>                                        rcu_assign_keypointer(key, NULL)
>                                        call_rcu(..., user_free_payload_rcu)
>                                      up_write(&key->sem)
>    key->type->read(key, ...)
>      upayload = user_key_payload_locked(key)
>      upayload->datalen             <-- NULL pointer dereference
> 
> Holding down_read(&key->sem) across validation and key->type->read() fixes
> both the unbalanced unlock and the race.
> 
Fixed in the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
