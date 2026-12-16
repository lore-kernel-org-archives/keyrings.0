Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432047;
	b=O9G/D7EB/4k3Lk+sQI/svwiAxJLqAE9mX3yyrL8ZB/LYFB3dtAWA4Orkv1PWa0V+er8B
	 aCfrnoHNyk68yjEjoKBowGeN8ozQ1Bhbsh2OghZyVr2SjxX4u1M9OaOJb9/auGAO5A0MC
	 dfe/Xro92Ve1TA/6gzhjwVs8Fk9AH+3KGiNuoOvfpH5dAk2FIRs4pHO0iCmbn82U/5Xdx
	 NFovxDdu3+HpJrWPBh0ZrtJ8ukwvn8mJ32mOGnSsCaIMp8IyncOQnO3q/N5J2PANEg/t5
	 3i5XeV1hUnZzQv0976irnePCFHgsARzHtCahQaJWd77t6PFJDRLDyWiWOnOZMFeDSOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432047;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=HgH59efxONRSOzAhJyxaJR7yMtRtZPzoE6/l5zHKtQI=;
	b=3iDS4aFDHjTtkDsLjElQXZMAJVv7i/Br6KePV7DZZg+VPxWsfpjVxWa3Z6JXMKbeh1ni
	 kMk45a7pPOQN99p+0TEo4Fs1AnIhdRJT6pGEIwoZHhz5G40z5/EdZrhaXig4qJrc+YyVc
	 QAqVykgcF7trZBZJUfHwwDLVVNK5jnqD5D27sv4qzSddNQpSVB2r6az+LcZ4dLy+eSA8u
	 QAvaS2MMHGc33k0Q10eTG8huaZtNBSegxgM0gXE4U4YgfGst87GB5hrgoxsaONlhhsHb+
	 1IxTQn/c6kuOK6/NOzGIjZ1QsUesGtz13dz60WDroZt4WpxX0LPJ4/BPkm5tqhi5j3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WsmZjR3h;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HIEsxsa3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WsmZjR3h;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HIEsxsa3;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B13606A322
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 14:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B13606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WsmZjR3h;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HIEsxsa3;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WsmZjR3h;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HIEsxsa3
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 92F5E1F78E;
	Wed, 16 Dec 2026 14:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797432044; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HgH59efxONRSOzAhJyxaJR7yMtRtZPzoE6/l5zHKtQI=;
	b=WsmZjR3hNhaHKSFFjVYh5l/KUFayMb+/8QwfpXb33VP8QRxgwPK0geDZf4E3DzisfHRTJq
	ACRIUSjWuA+LZ4Qm5oB/94U2YqJDj9e77dmmqA38Xnv49hnrzSHUGJKOmvevxsfDzjVhgM
	CaG5w5w/RIh7VoM618341GnjweKzOkc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797432044;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HgH59efxONRSOzAhJyxaJR7yMtRtZPzoE6/l5zHKtQI=;
	b=HIEsxsa3wF1vgW9NEXtERZWEDJF2228ghQsvHa6p0IE7J1GDb+696s2Hm5ZNj/VVj+lpcc
	sLgwjZMp2ecP0ZAQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797432044; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HgH59efxONRSOzAhJyxaJR7yMtRtZPzoE6/l5zHKtQI=;
	b=WsmZjR3hNhaHKSFFjVYh5l/KUFayMb+/8QwfpXb33VP8QRxgwPK0geDZf4E3DzisfHRTJq
	ACRIUSjWuA+LZ4Qm5oB/94U2YqJDj9e77dmmqA38Xnv49hnrzSHUGJKOmvevxsfDzjVhgM
	CaG5w5w/RIh7VoM618341GnjweKzOkc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797432044;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HgH59efxONRSOzAhJyxaJR7yMtRtZPzoE6/l5zHKtQI=;
	b=HIEsxsa3wF1vgW9NEXtERZWEDJF2228ghQsvHa6p0IE7J1GDb+696s2Hm5ZNj/VVj+lpcc
	sLgwjZMp2ecP0ZAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5EF0C13505;
	Wed, 16 Dec 2026 14:40:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 37gWFOyiImspMQAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 14:40:44 +0000
Message-ID: <a8978798-fd9d-4767-a64c-a375a6f03d6b@suse.de>
Date: Wed, 16 Dec 2026 15:40:44 +0100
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
Subject: Re: [PATCH v9 10/11] nvmet-auth: parse dhchap key from configfs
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
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-10-6fa48550137d@kernel.org>
 <sashiko-outbox-273009@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273009@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -13.29
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 

On 12/16/26 1:24 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvmet-auth: key_invalidate() in nvmet_auth_update_key()
>    breaks active ctrls
> - [Low] nvmet-auth: u8 pointer mismatch and duplicate kstrndup() in key
>    store
> --
> 
> commit 40af6df17006df57ad1a2d6613b5d006e9a260ba
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvmet-auth: parse dhchap key from configfs attribute
> 
> This commit parses DH-HMAC-CHAP keys into struct key objects when written to
> configfs instead of storing raw secret strings and creating keys on each
> controller setup, and drops the now unused nvme_auth_extract_key().
> 
>> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
>> index d505b357d239c..6339ac3731ced 100644
>> --- a/drivers/nvme/target/auth.c
>> +++ b/drivers/nvme/target/auth.c
>> @@ -19,53 +19,62 @@
>>   
>>   #include "nvmet.h"
>>   
>> +static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
>> +				 struct key *new_key)
>> +{
>> +	struct key *old_key = NULL;
>> +
>> +	if (set_ctrl) {
>> +		if (host->dhchap_ctrl_key) {
>> +			old_key = host->dhchap_ctrl_key;
>> +			if (key_serial(old_key) == key_serial(new_key))
>> +				return;
>> +		}
>> +		host->dhchap_ctrl_key = key_get(new_key);
>> +	} else {
>> +		if (host->dhchap_key) {
>> +			old_key = host->dhchap_key;
>> +			if (key_serial(old_key) == key_serial(new_key))
>> +				return;
>> +		}
>> +		host->dhchap_key = key_get(new_key);
>> +	}
>> +	if (old_key) {
>> +		pr_debug("%s: invalidated %s key %08x\n", __func__,
>> +			 set_ctrl ? "ctrl" : "host", key_serial(old_key));
>> +		key_invalidate(old_key);
>> +		key_put(old_key);
>> +	}
>> +}
> 
> [Severity: Medium]
> Can calling key_invalidate(old_key) here tear down active controllers while a
> handshake is in flight or when an I/O queue authenticates?
> 
No. We are calling key_validate() only when setting up a controller (ie 
when starting a new authentication). Once the authentication is running
we have a reference to that key, and do _not_ check the validity of the
key everytime we need to access the key payload.

> nvmet_setup_auth() now stores a shared reference to host->dhchap_key and
> host->dhchap_ctrl_key directly in ctrl->host_key and ctrl->ctrl_key.  Although
> key_invalidate() leaves the key payload intact, it sets KEY_FLAG_INVALIDATED,
> which causes key_validate() to return -ENOKEY:
> 
> drivers/nvme/common/auth.c:nvme_auth_transform_key() {
>      ...
> 	down_read(&key->sem);
> 	ret = key_validate(key);
> 	if (ret) {
> 		pr_warn("%s: key %08x invalidated\n",
> 			__func__, key_serial(key));
> 		up_read(&key->sem);
> 		return ret;
> 	}
>      ...
> }
> 
> If a generated key is rotated or rewritten via configfs during a running
> handshake, nvmet_auth_reply() -> nvmet_auth_host_hash() ->
> nvme_auth_transform_key() fails with -ENOKEY, sending DH-HMAC-CHAP_Failure1
> and tearing down the controller via nvmet_ctrl_fatal_error().
> 
Ah. right. The call to key_validate() is wrong here; we need just to 
check for key_is_positive(), everything else is nothing we should be
concerned here.
Fixing for the next version.

> The same failure hits I/O queue authentications (qid > 0) after key rotation
> because nvmet_execute_auth_send() only calls nvmet_setup_auth() when
> !req->sq->qid.
> 
> Even after commit "nvme-auth: distinguish between generated and
> pre-provisioned keys", generated keys are still invalidated here.  Unlinking
> the replaced key with key_unlink() instead of calling key_invalidate() would
> keep in-flight handshakes working while still freeing the key once the last
> controller reference is dropped.
> 
> [ ... ]
> 
>> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
>> index ff3a8d74de599..01a7e3bc87881 100644
>> --- a/drivers/nvme/target/configfs.c
>> +++ b/drivers/nvme/target/configfs.c
> 
> [ ... ]
> 
>> @@ -2251,9 +2265,19 @@ static ssize_t nvmet_host_dhchap_key_store(struct config_item *item,
>>   		const char *page, size_t count)
>>   {
>>   	struct nvmet_host *host = to_host(item);
>> +	u8 *keydata = NULL;
>> +	size_t len;
>>   	int ret;
>>   
>> -	ret = nvmet_auth_set_key(host, page, false);
>> +	len = strcspn(page, "\n");
>> +	if (len) {
>> +		keydata = kstrndup(page, len, GFP_KERNEL);
>> +		if (!keydata)
>> +			return -ENOMEM;
>> +	}
>> +
>> +	ret = nvmet_auth_set_key(host, keydata, false);
>> +	kfree_sensitive(keydata);
> 
> [Severity: Low]
> Should keydata be char * instead of u8 * here and in
> nvmet_host_dhchap_ctrl_key_store()?  kstrndup() returns char * and
> nvmet_auth_set_key() takes const char *, so using u8 * introduces a pointer
> signedness mismatch.
> 
> Both store handlers also duplicate the same strcspn(page, "\n") and
> kstrndup()/kfree_sensitive() copy, while nvmet_auth_set_key() already runs
> strcspn(secret, "\n") before calling nvme_dhchap_psk_create().
> 
Fixed with the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
