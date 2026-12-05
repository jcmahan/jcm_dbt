{% snapshot patient_snapshot %}

{{
    config 
    (
        strategy = 'check',
        unique_key = 'patient_id',
        check_cols = ['patient_name', 'patient_contact_number', 'patient_email_id', 'patient_address']

    )
}}

    select * from {{source('patient', 'patient_src')}}

{% endsnapshot %}